From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_buildFHSUserEnv{Chroot,Bubblewrap}:_link_gsetti?= =?utf-8?q?ngs-schemas_to_the_FHS=E2=80=A6?=
Date: Mon, 14 Mar 2022 21:56:33 +0000
Message-ID: <161739.c1067336822@nixpkgs.nixlore.dev>
In-Reply-To: <161739@nixpkgs.nixlore.dev>
References: <161739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161739#issuecomment-1067336822
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO remove `gsettings-desktop-schemas` and `hicolor-icon-theme`  from packages that use the appimage builder

Result of `nixpkgs-review pr 161739` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- ovftool
- timedoctor

  1 package blacklisted:

- appimage-run-tests

  5 packages failed to build:

- ciscoPacketTracer7
- ciscoPacketTracer8
- houdini
- quartus-prime-lite
- runescape

  109 packages built:

- Sylk
- altair
- android-studio (androidStudioPackages.stable)
- androidStudioPackages.beta
- androidStudioPackages.canary
- androidStudioPackages.dev
- anki-bin
- anytype
- appimage-run
- apple-music-electron
- arduino
- arduino-ci
- arduino-cli
- arduino-core
- beekeeper-studio
- betterdiscord-installer
- beyond-identity
- bitscope.chart
- bitscope.console
- bitscope.display
- bitscope.dso
- bitscope.logic
- bitscope.meter
- bitscope.proto
- bitscope.server
- bloomrpc
- bottles
- buttercup-desktop
- chrysalis
- clonehero
- conda
- cozy-drive
- crypto-org-wallet
- devdocs-desktop
- dropbox
- dropbox-cli
- electron-mail
- electronplayer
- esphome
- fahclient
- firefly-desktop
- flexoptix-app
- flutter (flutterPackages.stable)
- fspy
- heroic
- hover
- irccloud
- itch
- itch-setup
- joplin-desktop
- keeweb
- kodiPackages.steam-launcher
- lbry
- ledger-live-desktop
- left4gore-bin
- lens
- lightworks
- losslesscut-bin
- lunar-client
- lutris
- lutris-free
- marktext
- mate.caja-dropbox
- mathpix-snipping-tool
- minigalaxy
- mobilecoin-wallet
- molotov
- mycrypto
- neo4j-desktop
- notable
- notion-app-enhanced
- nuclear
- octant-desktop
- p3x-onenote
- pdfstudio
- pdfstudioviewer
- platformio
- playonlinux
- plex
- plexamp
- protontricks
- radicle-upstream
- rambox-pro
- saleae-logic-2
- session-desktop-appimage
- shticker-book-unwritten
- sidequest
- ssb-patchwork
- standardnotes
- station
- steam
- steam-run
- steam-tui
- steamcmd
- teensyduino
- timeular
- trezor-suite
- tusk
- unityhub
- unvanquished
- via
- vial
- vmware-horizon-client
- vscode-fhs
- vscodium-fhs
- wootility
- ytmdesktop
- zettlr
- zulip
