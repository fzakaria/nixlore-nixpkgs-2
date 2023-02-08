From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2_image: 2.0.5 -> 2.6.3
Date: Wed, 08 Feb 2023 11:01:45 +0000
Message-ID: <215200.c1422413486@nixpkgs.nixlore.dev>
In-Reply-To: <215200@nixpkgs.nixlore.dev>
References: <215200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215200#issuecomment-1422413486
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 215200` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- aqemu
- python310Packages.rl-coach

  1 package blacklisted:

- appimage-run-tests

  15 packages failed to build:

- toppler (fixed by pinning to older version)
- cot (python310Packages.cot, python311Packages.cot) => Fixed at #215329
- d1x-rebirth-full (requireFile)
- d2x-rebirth-full (requireFile)
- koboredux (requireFile)
- pureref (requireFile)
- python311Packages.pygame (cython problem, unrelated)
- python311Packages.pygame-gui (depends on pygame)
- python311Packages.pyrect (depends on pygame)
- python311Packages.pygetwindow (depends on pyrect)
- python311Packages.pyautogui (depends on pygetwindow)
- python311Packages.pytmx (depends on pygame)
- solo5 (fails at master, unrelated)
- ocamlPackages.ocaml-freestanding (depends on solo5)

  238 packages built:

- SDL2_image
- Sylk
- _20kly
- abbaye-des-morts
- alephone
- alephone-durandal
- alephone-eternal
- alephone-evil
- alephone-infinity
- alephone-marathon
- alephone-pathways-into-darkness
- alephone-pheonix
- alephone-red
- alephone-rubicon-x
- alpine-make-vm-image
- altair
- anbox
- anki-bin
- anytype
- appimage-run
- assaultcube
- beekeeper-studio
- betterdiscord-installer
- blobby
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
- chromium-bsu
- chrysalis
- cider
- cloud-init
- cloud-utils
- colima
- colobot
- commandergenius
- cozy-drive
- crawlTiles
- crypto-org-wallet
- devdocs-desktop
- devilutionx
- diffoscope
- dxx-rebirth
- electron-mail
- electronplayer
- endgame-singularity
- enigma
- fheroes2
- firefly-desktop
- flare
- flexoptix-app
- fluent-reader
- framesh
- freeciv
- freeciv_qt
- freeciv_sdl2
- freenukum
- frescobaldi
- frogatto
- fspy
- gnome.gnome-boxes
- gource
- guestfs-tools
- guile-sdl2
- hedgewars
- hikounomizu
- infra-arcana
- instead
- instead-launcher
- irccloud
- joplin-desktop
- keeperrl
- keet
- klystrack
- koboredux-free
- kodiPackages.steam-launcher
- lbreakouthd
- lbry
- ldtk
- ledger-live-desktop
- lens
- libguestfs
- libguestfs-with-appliance
- libresprite
- lima
- lima-bin
- lincity_ng
- linthesia
- linuxKernel.packages.linux_4_14.virtualbox
- linuxKernel.packages.linux_4_14_hardened.virtualbox
- linuxKernel.packages.linux_4_19.virtualbox
- linuxKernel.packages.linux_4_19_hardened.virtualbox
- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_10_hardened.virtualbox
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_5_15_hardened.virtualbox)
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_6_1.virtualbox
- linuxKernel.packages.linux_6_1_hardened.virtualbox
- linuxKernel.packages.linux_latest_libre.virtualbox
- linuxKernel.packages.linux_libre.virtualbox
- linuxKernel.packages.linux_lqx.virtualbox
- linuxKernel.packages.linux_testing_bcachefs.virtualbox
- linuxKernel.packages.linux_xanmod.virtualbox
- linuxKernel.packages.linux_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_stable.virtualbox)
- linuxKernel.packages.linux_zen.virtualbox
- liquidsoap
- logseq
- logstalgia
- losslesscut-bin
- lpairs2
- lunar-client
- lutris
- manaplus
- marktext
- mathpix-snipping-tool
- mendeley
- mepo
- methane
- minigalaxy
- mobilecoin-wallet
- molotov
- motrix
- multipass
- museeks
- mycrypto
- neo4j-desktop
- notable
- notion-app-enhanced
- nsz (python310Packages.nsz)
- nuclear
- ocamlPackages.tsdl-image
- octant-desktop
- open-watcom-bin
- open-watcom-bin-unwrapped
- opendune
- openmsx
- openspades
- osu-lazer-bin
- out-of-tree
- p3x-onenote
- passky-desktop
- picoloop
- pingus
- pioneer
- playonlinux
- plexamp
- polypane
- prboom-plus
- protontricks
- pysolfc
- python310Packages.guestfs
- python310Packages.kivy
- python310Packages.pyautogui
- python310Packages.pygame
- python310Packages.pygame-gui
- python310Packages.pygame_sdl2
- python310Packages.pygetwindow
- python310Packages.pyrect
- python310Packages.pysdl2
- python310Packages.pytmx
- python311Packages.guestfs
- python311Packages.kivy
- python311Packages.nsz
- python311Packages.pygame_sdl2
- python311Packages.pysdl2
- qemu
- qemu-utils
- qemu_full
- qemu_kvm
- qtemu
- quickemu
- radicle-upstream
- rambox
- raven-reader
- redeclipse
- remnote
- renpy
- rocksndiamonds
- saleae-logic-2
- sauerbraten
- sdlpop
- session-desktop
- solarus
- solarus-quest-editor
- sonixd
- ssb-patchwork
- standardnotes
- station
- steam
- steam-rom-manager
- steam-run
- steam-tui
- steamcmd
- steamos-devkit
- superTux
- tauon
- the-legend-of-edgar
- timeular
- tome4
- trackballs
- trezor-suite
- trigger
- tusk
- uhk-agent
- uhk-udev-rules
- ultrastardx
- unityhub
- vagrant
- vcmi
- vdrift
- vdrift-bin
- via
- vial
- video2midi
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack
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
- zpool-auto-expand-partitions
- zulip

Unrelated problems:
  - python3.11-pygame (unrelated)
    - longintrepr.h: No such file or directory
    - https://github.com/cython/cython/issues/4461

Everything seems handled.
