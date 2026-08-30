cask "ration" do
  version "0.1.2"
  sha256 "06d71876bf125924cd6650813ddb925e132306792269673d8759c0cea120954c"

  url "https://github.com/solodynamo/Ration/releases/download/v#{version}/Ration.dmg"
  name "Ration"
  desc "Menu-bar usage monitor for Claude Code"
  homepage "https://github.com/solodynamo/Ration"

  depends_on macos: :ventura

  app "Ration.app"

  # The .dmg is ad-hoc signed, not notarized (no paid Apple Developer
  # account behind this project yet), so Gatekeeper would otherwise refuse
  # to launch it with an "unidentified developer" block on first run.
  # Stripping the quarantine flag here is the automated equivalent of the
  # right-click > Open a manual .dmg download needs.
  postflight do
    system_command "/usr/bin/xattr",
                    args: ["-cr", "#{appdir}/Ration.app"],
                    sudo: false
  end

  zap trash: [
    "~/Library/Preferences/com.solodynamo.ration.plist",
  ]
end
