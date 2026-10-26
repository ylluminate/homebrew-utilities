cask "kestrel" do
  # Release v1.2 still reports 1.0 in Info.plist; track the release tag instead.
  version "1.2"
  sha256 "cc817091391543d661414d8f069a232ae4efbd586af84986f0bb9b3a00871d43"

  url "https://github.com/bishosilwal/kestrel-browser/releases/download/v#{version}/Kestrel.zip"
  name "Kestrel"
  desc "Lightweight WebKit browser with sleeping tabs and ad blocking"
  homepage "https://github.com/bishosilwal/kestrel-browser"

  # No in-app updater; the tap's daily autobump handles version and checksum.
  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Kestrel.app"

  # Config.swift stores settings and browsing data in Application Support/Kestrel.
  # The other paths use the bundle id verified in the release's Info.plist.
  zap trash: [
    "~/Library/Application Support/Kestrel",
    "~/Library/Caches/com.kestrel.browser",
    "~/Library/HTTPStorages/com.kestrel.browser",
    "~/Library/Preferences/com.kestrel.browser.plist",
    "~/Library/Saved Application State/com.kestrel.browser.savedState",
    "~/Library/WebKit/com.kestrel.browser",
  ]

  caveats <<~EOS
    Kestrel is ad-hoc signed and not notarized by Apple. macOS may block the
    first launch; if you trust this release, approve it under System Settings
    > Privacy & Security. This cask does not remove quarantine automatically.

    `brew uninstall --zap kestrel` removes browsing history, bookmarks, saved
    sessions and settings in ~/Library/Application Support/Kestrel.
  EOS
end
