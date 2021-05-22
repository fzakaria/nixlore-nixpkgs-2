From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: only set -webengine-webrtc-pipewire with qt >= 5.15
Date: Sat, 22 May 2021 22:59:33 +0000
Message-ID: <124078.c846473566@nixpkgs.nixlore.dev>
In-Reply-To: <124078@nixpkgs.nixlore.dev>
References: <124078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124078#issuecomment-846473566
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124078` at 4cbb2040 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  102 packages marked as broken and skipped:

- libsForQt512.akonadi-calendar
- libsForQt512.akonadi-contacts
- libsForQt512.akonadi-import-wizard
- libsForQt512.akonadiconsole
- libsForQt512.akregator
- libsForQt512.calendarsupport
- libsForQt512.eventviews
- libsForQt512.incidenceeditor
- libsForQt512.kaddressbook
- libsForQt512.kalarm
- ...

  7 packages skipped due to time constraints:

- falkon
- golden-cheetah
- kexi
- libsForQt514.konqueror
- minizincide
- musescore
- rstudio

  11 packages built successfully:

- calamares
- csound-qt
- qt512.qtwebengine (libsForQt512.qtwebengine)
- qt512.qtwebview (libsForQt512.qtwebview)
- libsForQt514.kreport
- libsForQt514.libkgapi
- libsForQt514.marble
- qt514.qtwebengine (libsForQt514.qtwebengine)
- qt514.qtwebview (libsForQt514.qtwebview)
- python-qt
- zeal

  6 suggestions:

- warning: unused-argument

Unused argument: `runCommand`.
Near pkgs/development/libraries/qt-5/modules/qtwebengine.nix:18:26:
```
   |
18 | , cups, darwin, openbsm, runCommand, xcbuild, writeScriptBin
   |                          ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qt-5/qtModule.nix:56:5:
```
   |
56 |     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`fdl13` is a deprecated license, please check if project uses `fdl13Plus` or `fdl13Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qt-5/qtModule.nix:56:5:
```
   |
56 |     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qt-5/qtModule.nix:56:5:
```
   |
56 |     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qt-5/qtModule.nix:56:5:
```
   |
56 |     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/qt-5/modules/qtwebengine.nix:20:16:
```
   |
20 | , lib, stdenv, fetchpatch
   |                ^
```
--------

Result of `nixpkgs-review pr 124078` at 4cbb2040 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  102 packages marked as broken and skipped:

- libsForQt512.akonadi-calendar
- libsForQt512.akonadi-contacts
- libsForQt512.akonadi-import-wizard
- libsForQt512.akonadiconsole
- libsForQt512.akregator
- libsForQt512.calendarsupport
- libsForQt512.eventviews
- libsForQt512.incidenceeditor
- libsForQt512.kaddressbook
- libsForQt512.kalarm
- ...

  9 packages skipped due to time constraints:

- falkon
- golden-cheetah
- kexi
- libsForQt514.konqueror
- libsForQt514.libkgapi
- musescore
- plex-media-player
- rstudio
- rstudioWrapper

  16 packages built successfully:

- calamares
- csound-qt
- qt512.full (libsForQt512.full)
- qt512.qtwebengine (libsForQt512.qtwebengine)
- qt512.qtwebview (libsForQt512.qtwebview)
- qt514.full (libsForQt514.full)
- libsForQt514.kreport
- libsForQt514.marble
- qt514.qtwebengine (libsForQt514.qtwebengine)
- qt514.qtwebview (libsForQt514.qtwebview)
- mendeley
- minizincide
- nmapsi4
- p4v
- python-qt
- zeal

  6 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qt-5/qtModule.nix:56:5:
```
   |
56 |     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/qt-5/modules/qtwebengine.nix:20:16:
```
   |
20 | , lib, stdenv, fetchpatch
   |                ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qt-5/qtModule.nix:56:5:
```
   |
56 |     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qt-5/qtModule.nix:56:5:
```
   |
56 |     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
   |     ^
```
- warning: unused-argument

Unused argument: `runCommand`.
Near pkgs/development/libraries/qt-5/modules/qtwebengine.nix:18:26:
```
   |
18 | , cups, darwin, openbsm, runCommand, xcbuild, writeScriptBin
   |                          ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`fdl13` is a deprecated license, please check if project uses `fdl13Plus` or `fdl13Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qt-5/qtModule.nix:56:5:
```
   |
56 |     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
   |     ^
```
