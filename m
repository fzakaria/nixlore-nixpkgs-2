From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: fix source exceeding output limit
Date: Mon, 29 Mar 2021 14:32:45 +0000
Message-ID: <117923.c809428837@nixpkgs.nixlore.dev>
In-Reply-To: <117923@nixpkgs.nixlore.dev>
References: <117923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117923#issuecomment-809428837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 117923` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  35 packages failed to build and already failed to build on hydra master:

- fcitx-engines.libpinyin: log was empty
- fcitx5-chinese-addons: log was empty
- libsForQt5.akonadi-import-wizard: log was empty
- libsForQt5.akonadiconsole: log was empty
- libsForQt5.akregator: log was empty
- libsForQt5.kaddressbook: log was empty
- libsForQt5.kalarm: log was empty
- libsForQt5.kdepim-addons: log was empty
- libsForQt5.kdepim-runtime: log was empty
- libsForQt5.kmail: log was empty
- libsForQt5.konqueror: log was empty
- libsForQt5.kontact: log was empty
- libsForQt5.libksieve: log was empty
- libsForQt5.mailcommon: log was empty
- libsForQt5.mbox-importer: log was empty
- libsForQt5.pim-data-exporter: log was empty
- libsForQt5.pim-sieve-editor: log was empty
- luminanceHDR: log was empty
- mellowplayer: log was empty
- nextcloud-client: log was empty
- psi: log was empty
- python38Packages.foxdot: log was empty
- spyder: log was empty
- python39Packages.foxdot: log was empty
- python39Packages.spyder: log was empty
- qmapshack: log was empty
- qolibri: log was empty
- seafile-client: log was empty
- sigil: log was empty
- skrooge: log was empty
- sonic-pi: log was empty
- supercollider: log was empty
- supercollider_scel: log was empty
- syncthingtray: log was empty
- tageditor: log was empty

  33 packages failed to build and are new build failures:

- (libsForQt515.akonadi-import-wizard: log was empty
- ,plasma5Packages.akonadi-import-wizard): log was empty
- (libsForQt515.akonadiconsole: log was empty
- ,plasma5Packages.akonadiconsole): log was empty
- (libsForQt515.akregator: log was empty
- ,plasma5Packages.akregator): log was empty
- (libsForQt515.kaddressbook: log was empty
- ,plasma5Packages.kaddressbook): log was empty
- (libsForQt515.kalarm: log was empty
- ,plasma5Packages.kalarm): log was empty
- (libsForQt515.kdepim-addons: log was empty
- ,plasma5Packages.kdepim-addons): log was empty
- (libsForQt515.kdepim-runtime: log was empty
- ,plasma5Packages.kdepim-runtime): log was empty
- (libsForQt515.kmail: log was empty
- ,plasma5Packages.kmail): log was empty
- (libsForQt515.konqueror: log was empty
- ,plasma5Packages.konqueror): log was empty
- (libsForQt515.kontact: log was empty
- ,plasma5Packages.kontact): log was empty
- (libsForQt515.libksieve: log was empty
- ,plasma5Packages.libksieve): log was empty
- (libsForQt515.mailcommon: log was empty
- ,plasma5Packages.mailcommon): log was empty
- (libsForQt515.mbox-importer: log was empty
- ,plasma5Packages.mbox-importer): log was empty
- (libsForQt515.pim-data-exporter: log was empty
- ,plasma5Packages.pim-data-exporter): log was empty
- (libsForQt515.pim-sieve-editor: log was empty
- ,plasma5Packages.pim-sieve-editor): log was empty
- (python38Packages.spyder): log was empty
- yuzu-ea: log was empty
- yuzu-mainline: log was empty

86 packages built:

- amarok (amarok-kf5)
- anki
- ankisyncd
- calibre
- calligra
- clipgrab
- cq-editor
- csound-qt
- eagle
- frescobaldi
- ghostwriter
- hydrus
- insync-v3
- jellyfin-mpv-shim
- kbibtex
- kdev-php
- kdev-python
- kdevelop
- kdevelop-unwrapped
- libsForQt5.akonadi-calendar (libsForQt515.akonadi-calendar ,plasma5Packages.akonadi-calendar)
- libsForQt5.akonadi-contacts (libsForQt515.akonadi-contacts ,plasma5Packages.akonadi-contacts)
- libsForQt5.calendarsupport (libsForQt515.calendarsupport ,plasma5Packages.calendarsupport)
- libsForQt5.eventviews (libsForQt515.eventviews ,plasma5Packages.eventviews)
- qt5Full (qt5.full)
- libsForQt5.incidenceeditor (libsForQt515.incidenceeditor ,plasma5Packages.incidenceeditor)
- libsForQt5.kde-cli-tools (libsForQt515.kde-cli-tools ,plasma5Packages.kde-cli-tools)
- libsForQt5.kdeplasma-addons (libsForQt515.kdeplasma-addons ,plasma5Packages.kdeplasma-addons)
- libsForQt5.kgpg (libsForQt515.kgpg ,plasma5Packages.kgpg)
- libsForQt5.khotkeys (libsForQt515.khotkeys ,plasma5Packages.khotkeys)
- libsForQt5.kinfocenter (libsForQt515.kinfocenter ,plasma5Packages.kinfocenter)
- libsForQt5.kmail-account-wizard (libsForQt515.kmail-account-wizard ,plasma5Packages.kmail-account-wizard)
- libsForQt5.kmailtransport (libsForQt515.kmailtransport ,plasma5Packages.kmailtransport)
- libsForQt5.kmenuedit (libsForQt515.kmenuedit ,plasma5Packages.kmenuedit)
- libsForQt5.knotes (libsForQt515.knotes ,plasma5Packages.knotes)
- libsForQt5.korganizer (libsForQt515.korganizer ,plasma5Packages.korganizer)
- libsForQt5.kreport (libsForQt515.kreport ,plasma5Packages.kreport)
- libsForQt5.krohnkite (libsForQt515.krohnkite ,plasma5Packages.krohnkite)
- libsForQt5.ksysguard (libsForQt515.ksysguard ,plasma5Packages.ksysguard)
- libsForQt5.kwin-dynamic-workspaces (libsForQt515.kwin-dynamic-workspaces ,plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (libsForQt515.kwin-tiling ,plasma5Packages.kwin-tiling)
- libsForQt5.libgravatar (libsForQt515.libgravatar ,plasma5Packages.libgravatar)
- libsForQt5.libkdepim (libsForQt515.libkdepim ,plasma5Packages.libkdepim)
- libsForQt5.libkgapi (libsForQt515.libkgapi ,plasma5Packages.libkgapi)
- libsForQt5.libksysguard (libsForQt515.libksysguard ,plasma5Packages.libksysguard)
- libsForQt5.mailimporter (libsForQt515.mailimporter ,plasma5Packages.mailimporter)
- libsForQt5.marble (libsForQt515.marble ,plasma5Packages.marble)
- libsForQt5.parachute (libsForQt515.parachute ,plasma5Packages.parachute)
- libsForQt5.pimcommon (libsForQt515.pimcommon ,plasma5Packages.pimcommon)
- libsForQt5.plasma-browser-integration (libsForQt515.plasma-browser-integration ,plasma5Packages.plasma-browser-integration)
- libsForQt5.plasma-desktop (libsForQt515.plasma-desktop ,plasma5Packages.plasma-desktop)
- libsForQt5.plasma-disks (libsForQt515.plasma-disks ,plasma5Packages.plasma-disks)
- libsForQt5.plasma-systemmonitor (libsForQt515.plasma-systemmonitor ,plasma5Packages.plasma-systemmonitor)
- libsForQt5.plasma-vault (libsForQt515.plasma-vault ,plasma5Packages.plasma-vault)
- libsForQt5.plasma-workspace (libsForQt515.plasma-workspace ,plasma5Packages.plasma-workspace)
- libsForQt5.powerdevil (libsForQt515.powerdevil ,plasma5Packages.powerdevil)
- qt5.qtwebengine (libsForQt5.qtwebengine ,qt515.qtwebengine)
- qt5.qtwebview (libsForQt5.qtwebview ,qt515.qtwebview)
- libsForQt5.systemsettings (libsForQt515.systemsettings ,plasma5Packages.systemsettings)
- mnemosyne
- onionshare-gui
- pentobi
- psi-plus
- python38Packages.pyqtwebengine
- python38Packages.pyside2
- python38Packages.pyside2-tools
- python38Packages.spyder_3
- python38Packages.tumpa
- python39Packages.pyqtwebengine
- python39Packages.pyside2
- python39Packages.pyside2-tools
- python39Packages.spyder_3
- python39Packages.tumpa
- qsyncthingtray
- qutebrowser
- radare2-cutter
- rssguard
- semantik
- sl1-to-photon
- syncplay
- teamspeak_client
- trojita
- vnote
- wacomtablet
- webmacs
- zanshin
- zombietrackergps

message-lib FTBFS^
```
       >   compatible with requested version "5.15.3".
       >
       >   The following configuration files were considered but not accepted:
       >
       >     /nix/store/lg0gwblna9njvb8alv8rhljqm52q85z0-qtdeclarative-5.15.2-dev/lib/cmake/Qt5Quick/Qt5QuickConfig.cmake, version: 5.15.2
```
