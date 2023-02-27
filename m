From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2_mixer: 2.0.4 -> 2.6.3
Date: Mon, 27 Feb 2023 18:01:24 +0000
Message-ID: <218646.c1446796756@nixpkgs.nixlore.dev>
In-Reply-To: <218646@nixpkgs.nixlore.dev>
References: <218646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218646#issuecomment-1446796756
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 218646` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python310Packages.rl-coach

  1 package blacklisted:

- appimage-run-tests

  13 packages failed to build:

- lzwolf => builds at master, pinned to 2.0.4, a newer version is available (that will likely work without pinning), but requires further investigation.
- frogatto => #218678
- manaplus => #218679
- python311Packages.pygame => #218680
- python311Packages.pyautogui => depends on pygame
- python311Packages.pygame-gui => depends on pygame
- python311Packages.pygetwindow => depends on pygame
- python311Packages.pyrect => depends on pygame
- python311Packages.pytmx => depends on pygame
- d1x-rebirth-full => requireFile
- d2x-rebirth-full => requireFile
- pureref => requireFile
- worldofgoo => requireFile

  180 packages built:

- SDL2_mixer
- Sylk
- _1oom
- _20kly
- abbaye-des-morts
- altair
- anki-bin
- anytype
- appimage-run
- augustus
- beekeeper-studio
- betterdiscord-installer
- blobwars
- blockattack
- bloomrpc
- bootstrap-studio
- brutalmaze
- buttercup-desktop
- caprine-bin
- cataclysm-dda
- cataclysm-dda-git
- cdogs-sdl
- chocolateDoom
- chromium-bsu
- chrysalis
- cider
- commandergenius
- cozy-drive
- craftos-pc
- crawlTiles
- crispyDoom
- crypto-org-wallet
- devdocs-desktop
- dxx-rebirth
- ecwolf
- eduke32
- electron-mail
- electronplayer
- endgame-singularity
- enigma
- eternity
- fheroes2
- firefly-desktop
- flare
- flexoptix-app
- fluent-reader
- framesh
- freeciv
- freeciv_qt
- freeciv_sdl2
- frescobaldi
- fspy
- gemrb
- guile-sdl2
- hedgewars
- infra-arcana
- instead
- instead-launcher
- irccloud
- ivan
- joplin-desktop
- julius
- jumpnbump
- keet
- kodiPackages.steam-launcher
- lbreakouthd
- lbry
- ldtk
- ledger-live-desktop
- lens
- liberal-crime-squad
- lightspark
- lincity_ng
- logseq
- losslesscut-bin
- lpairs2
- lunar-client
- lutris
- mar1d
- marktext
- mathpix-snipping-tool
- mendeley
- methane
- minigalaxy
- mobilecoin-wallet
- molotov
- motrix
- museeks
- mycrypto
- neo4j-desktop
- notable
- notion-app-enhanced
- np2kai
- nsz (python310Packages.nsz)
- nuclear
- nxengine-evo
- ocamlPackages.tsdl-mixer
- octant-desktop
- opendune
- opensupaplex
- osu-lazer-bin
- p3x-onenote
- passky-desktop
- pingus
- playonlinux
- plexamp
- polypane
- prboom-plus
- protontricks
- protonup-qt
- pysolfc
- python310Packages.kivy
- python310Packages.pyautogui
- python310Packages.pygame
- python310Packages.pygame-gui
- python310Packages.pygame_sdl2
- python310Packages.pygetwindow
- python310Packages.pyrect
- python310Packages.pysdl2
- python310Packages.pytmx
- python311Packages.kivy
- python311Packages.nsz
- python311Packages.pygame_sdl2
- python311Packages.pysdl2
- radicle-upstream
- rambox
- raven-reader
- redeclipse
- remnote
- renpy
- rocksndiamonds
- ryujinx
- saleae-logic-2
- sauerbraten
- session-desktop
- sfrotz
- sonixd
- space-cadet-pinball
- srb2
- srb2kart
- ssb-patchwork
- standardnotes
- station
- steam
- steam-rom-manager
- steam-run
- steam-small
- steam-tui
- steamcmd
- steamos-devkit
- taisei
- tauon
- the-legend-of-edgar
- timeular
- toppler
- trackballs
- trezor-suite
- tusk
- uhk-agent
- uhk-udev-rules
- ultrastardx
- unityhub
- vcmi
- vengi-tools
- via
- vial
- video2midi
- vvvvvv
- wargus
- wesnoth
- widelands
- wootility
- wpsoffice
- wpsoffice-cn
- xivlauncher
- youtube-music
- ytmdesktop
- zecwallet-lite
- zettlr
- zulip
