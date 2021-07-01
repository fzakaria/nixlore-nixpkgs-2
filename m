From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] change various expressions to use pname and version
Date: Thu, 01 Jul 2021 08:45:43 +0000
Message-ID: <128843.c872052657@nixpkgs.nixlore.dev>
In-Reply-To: <128843@nixpkgs.nixlore.dev>
References: <128843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128843#issuecomment-872052657
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128843` at 9ceb7f39 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt514.plasma-sdk <https://gist.github.com/409369b77ebb127b8f88f6b942cf5606>

  80 packages skipped due to time constraints:

- amarok (amarok-kf5)
- kbibtex
- kdev-php
- kdev-python
- kdevelop
- kdevelop-unwrapped
- kexi
- kile
- libsForQt5.akregator (libsForQt515.akregator ,plasma5Packages.akregator)
- libsForQt5.dolphin (libsForQt515.dolphin ,plasma5Packages.dolphin)
- ...

  27 packages built successfully:

- editorconfig-core-c
- funnelweb
- libsForQt5.dragon (libsForQt515.dragon ,plasma5Packages.dragon)
- libsForQt5.kde-cli-tools (libsForQt515.kde-cli-tools ,plasma5Packages.kde-cli-tools)
- libsForQt5.khotkeys (libsForQt515.khotkeys ,plasma5Packages.khotkeys)
- libsForQt5.kmail-account-wizard (libsForQt515.kmail-account-wizard ,plasma5Packages.kmail-account-wizard)
- libsForQt5.kmenuedit (libsForQt515.kmenuedit ,plasma5Packages.kmenuedit)
- libsForQt5.kompare (libsForQt515.kompare ,plasma5Packages.kompare)
- libsForQt5.krohnkite (libsForQt515.krohnkite ,plasma5Packages.krohnkite)
- libsForQt5.ktexteditor (libsForQt515.ktexteditor ,plasma5Packages.ktexteditor)
- libsForQt5.kwin-dynamic-workspaces (libsForQt515.kwin-dynamic-workspaces ,plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (libsForQt515.kwin-tiling ,plasma5Packages.kwin-tiling)
- libsForQt5.parachute (libsForQt515.parachute ,plasma5Packages.parachute)
- libsForQt5.pim-data-exporter (libsForQt515.pim-data-exporter ,plasma5Packages.pim-data-exporter)
- libsForQt5.plasma-browser-integration (libsForQt515.plasma-browser-integration ,plasma5Packages.plasma-browser-integration)
- libsForQt5.plasma-disks (libsForQt515.plasma-disks ,plasma5Packages.plasma-disks)
- libsForQt5.plasma-sdk (libsForQt515.plasma-sdk ,plasma5Packages.plasma-sdk)
- libsForQt5.plasma-workspace (libsForQt515.plasma-workspace ,plasma5Packages.plasma-workspace)
- libsForQt5.systemsettings (libsForQt515.systemsettings ,plasma5Packages.systemsettings)
- libsForQt514.ktexteditor
- lnav
- mfcl2700dncupswrapper
- pantheon.elementary-code
- rolespec
- sec
- tortoisehg
- yank

  6 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/literate-programming/funnelweb/default.nix:27:5:
```
   |
27 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/literate-programming/funnelweb/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/rolespec/default.nix:25:3:
```
   |
25 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/literate-programming/funnelweb/default.nix:13:3:
```
   |
13 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/cups/drivers/mfcl2700dncupswrapper/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/rolespec/default.nix:43:5:
```
   |
43 |     license = licenses.gpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128843` at bd960d90 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- libsForQt514.plasma-sdk <https://gist.github.com/23cc2c054914c5e697e76a24835fdbb9>
- lnav <https://gist.github.com/4e22ae855d9f2837b9112569b1def581>

  76 packages skipped due to time constraints:

- kdev-php
- kdev-python
- kdevelop-unwrapped
- kexi
- libsForQt5.akregator (libsForQt515.akregator ,plasma5Packages.akregator)
- libsForQt5.dolphin (libsForQt515.dolphin ,plasma5Packages.dolphin)
- libsForQt5.dolphin-plugins (libsForQt515.dolphin-plugins ,plasma5Packages.dolphin-plugins)
- libsForQt5.kate (libsForQt515.kate ,plasma5Packages.kate)
- libsForQt5.kdepim-addons (libsForQt515.kdepim-addons ,plasma5Packages.kdepim-addons)
- libsForQt5.kdeplasma-addons (libsForQt515.kdeplasma-addons ,plasma5Packages.kdeplasma-addons)
- ...

  24 packages built successfully:

- editorconfig-core-c
- funnelweb
- libsForQt5.dragon (libsForQt515.dragon ,plasma5Packages.dragon)
- libsForQt5.kde-cli-tools (libsForQt515.kde-cli-tools ,plasma5Packages.kde-cli-tools)
- libsForQt5.khotkeys (libsForQt515.khotkeys ,plasma5Packages.khotkeys)
- libsForQt5.kmail-account-wizard (libsForQt515.kmail-account-wizard ,plasma5Packages.kmail-account-wizard)
- libsForQt5.kmenuedit (libsForQt515.kmenuedit ,plasma5Packages.kmenuedit)
- libsForQt5.kompare (libsForQt515.kompare ,plasma5Packages.kompare)
- libsForQt5.krohnkite (libsForQt515.krohnkite ,plasma5Packages.krohnkite)
- libsForQt5.ktexteditor (libsForQt515.ktexteditor ,plasma5Packages.ktexteditor)
- libsForQt5.kwin-dynamic-workspaces (libsForQt515.kwin-dynamic-workspaces ,plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (libsForQt515.kwin-tiling ,plasma5Packages.kwin-tiling)
- libsForQt5.parachute (libsForQt515.parachute ,plasma5Packages.parachute)
- libsForQt5.pim-data-exporter (libsForQt515.pim-data-exporter ,plasma5Packages.pim-data-exporter)
- libsForQt5.plasma-browser-integration (libsForQt515.plasma-browser-integration ,plasma5Packages.plasma-browser-integration)
- libsForQt5.plasma-disks (libsForQt515.plasma-disks ,plasma5Packages.plasma-disks)
- libsForQt5.plasma-sdk (libsForQt515.plasma-sdk ,plasma5Packages.plasma-sdk)
- libsForQt5.plasma-workspace (libsForQt515.plasma-workspace ,plasma5Packages.plasma-workspace)
- libsForQt5.systemsettings (libsForQt515.systemsettings ,plasma5Packages.systemsettings)
- libsForQt514.ktexteditor
- pantheon.elementary-code
- rolespec
- sec
- yank

  5 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/literate-programming/funnelweb/default.nix:12:3:
```
   |
12 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/rolespec/default.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/literate-programming/funnelweb/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/rolespec/default.nix:42:5:
```
   |
42 |     license = licenses.gpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/literate-programming/funnelweb/default.nix:26:5:
```
   |
26 |     license = licenses.gpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
