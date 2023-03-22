From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squashfsTools: 4.5.1 -> 4.6
Date: Wed, 22 Mar 2023 20:31:43 +0000
Message-ID: <221855.r1353431104@nixpkgs.nixlore.dev>
In-Reply-To: <221855@nixpkgs.nixlore.dev>
References: <221855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221855#pullrequestreview-1353431104
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested against master, `pureref` fails because it uses a `requireFile`. The `systemd-portabled` test works as well.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- appimage-run-tests

  1 package failed to build:

- pureref

  107 packages built:

- Sylk
- altair
- anytype
- appimage-run
- appimagekit
- apptainer
- apptainer-overriden-nixos
- authy
- beekeeper-studio
- betterdiscord-installer
- binwalk (python310Packages.binwalk)
- blockbench-electron
- bloomrpc
- bootstrap-studio
- buttercup-desktop
- caprine-bin
- chrysalis
- cider
- cozy-drive
- crypto-org-wallet
- devdocs-desktop
- diffoscope
- diffoscopeMinimal
- distrobuilder
- dracut
- electron-mail
- electronplayer
- firefly-desktop
- flexoptix-app
- fluent-reader
- framesh
- freetube
- fspy
- irccloud
- jetbrains-toolbox
- jitsi-meet-electron
- joplin-desktop
- keet
- lbry
- ldtk
- ledger-live-desktop
- lens
- localsend
- logseq
- losslesscut-bin
- lunar-client
- lxd
- marktext
- mathpix-snipping-tool
- mendeley
- mobilecoin-wallet
- molotov
- motrix
- museeks
- mycrypto
- neo4j-desktop
- notable
- notion-app-enhanced
- nuclear
- octant-desktop
- openlens
- osu-lazer-bin
- p3x-onenote
- passky-desktop
- pcloud
- plexamp
- polypane
- protonup-qt
- python310Packages.binwalk-full
- python311Packages.binwalk
- python311Packages.binwalk-full
- radicle-upstream
- rambox
- raven-reader
- remnote
- ripcord
- saleae-logic-2
- session-desktop
- singularity
- singularity-overriden-nixos
- sonixd
- soulseekqt
- spotify
- spotifywm
- squashfsTools
- ssb-patchwork
- standardnotes
- station
- steam-rom-manager
- super-productivity
- termius
- timeular
- todoist-electron
- trezor-suite
- tusk
- udocker
- uhk-agent
- uhk-udev-rules
- unityhub
- via
- vial
- wootility
- youtube-music
- ytmdesktop
- zecwallet-lite
- zettlr
- zulip

Reviewed-by: raphaelr <raphaelr@users.noreply.github.com>
