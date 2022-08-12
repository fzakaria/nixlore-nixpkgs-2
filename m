From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] steam: fix opengl inside pressure-vessel
Date: Fri, 12 Aug 2022 22:33:54 +0000
Message-ID: <186345.r1071823669@nixpkgs.nixlore.dev>
In-Reply-To: <186345@nixpkgs.nixlore.dev>
References: <186345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186345#pullrequestreview-1071823669
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/186345

1 package marked as broken and skipped:
steam-run-native

3 packages failed to build:
ciscoPacketTracer7 ciscoPacketTracer8 flexoptix-app

84 packages built:
Sylk altair android-studio androidStudioPackages.beta androidStudioPackages.canary androidStudioPackages.dev anki-bin anytype apple-music-electron beekeeper-studio betterdiscord-installer bloomrpc bottles buttercup-desktop caprine-bin chrysalis cider cozy-drive crypto-org-wallet devdocs-desktop electron-mail electronplayer firefly-desktop fspy heroic irccloud itch itch-setup joplin-desktop keeweb kodiPackages.steam-launcher lbry ledger-live-desktop lens losslesscut-bin lunar-client lutris lutris-free marktext mathpix-snipping-tool minigalaxy mobilecoin-wallet molotov mycrypto neo4j-desktop notable notion-app-enhanced nuclear octant-desktop p3x-onenote playonlinux plexamp protontricks radicle-upstream rambox rambox-pro raven-reader remnote saleae-logic-2 session-desktop-appimage sonixd ssb-patchwork standardnotes station steam steam-run steam-tui steamcmd timeular trezor-suite tusk uhk-agent uhk-udev-rules unityhub via vial vscode-fhs vscodium-fhs webtorrent_desktop wootility wpsoffice xivlauncher ytmdesktop zettlr
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
