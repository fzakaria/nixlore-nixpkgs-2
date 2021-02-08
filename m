From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Small updates
Date: Mon, 08 Feb 2021 01:27:48 +0000
Message-ID: <112352.c774811311@nixpkgs.nixlore.dev>
In-Reply-To: <112352@nixpkgs.nixlore.dev>
References: <112352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112352#issuecomment-774811311
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112352` at a865ec21 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- lxpanel <https://gist.github.com/1bdcde744a12dc35e6ca857d62073e59>

  13 packages built:

- jgmenu <https://gist.github.com/5ec2b83dd039125e7c87054d87d3acf7>
- libfm <https://gist.github.com/8072511e54f276e30686041cad74b03d>
- libfm-extra <https://gist.github.com/9115496b1f5e12d3d5a79b5a8cfbe2c5>
- lxqt.libfm-qt <https://gist.github.com/8fa4506aed7bfb6fce7d585636344ae1>
- lxqt.lximage-qt <https://gist.github.com/667523442d83aadbb6976a523d55d577>
- lxqt.lxqt-archiver <https://gist.github.com/3ed8d659474b0aa8c10904b560e4a466>
- lxqt.lxqt-panel <https://gist.github.com/e7b8257bb18e7e40c51d160b8861771b>
- lxqt.lxqt-qtplugin <https://gist.github.com/680ee2de7615827e118e43707a4f1c38>
- lxqt.lxqt-runner <https://gist.github.com/c64cc8f5782089a156436d48c4867ebc>
- pcmanfm-qt <https://gist.github.com/a99c9302c92b740dc855447bb2746cae> (lxqt.pcmanfm-qt)
- menu-cache <https://gist.github.com/3ef1a9ffb5f251d22640f56baf5ebeca>
- openbox-menu <https://gist.github.com/5d701fbfc1272bbc2a54b81ae447c33f>
- pcmanfm <https://gist.github.com/cee4ac5f92fba13bae24e4e5986cfaa5>

  9 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/lxde/core/lxpanel/default.nix:31:5:
```
   |
31 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/lxqt/lximage-qt/default.nix:50:5:
```
   |
50 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/lxqt/lxqt-archiver/default.nix:47:5:
```
   |
47 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/lxqt/pcmanfm-qt/default.nix:52:5:
```
   |
52 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/desktops/lxqt/libfm-qt/default.nix:51:5:
```
   |
51 |     license = licenses.lgpl21;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/desktops/lxqt/lxqt-panel/default.nix:78:5:
```
   |
78 |     license = licenses.lgpl21;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/desktops/lxqt/lxqt-qtplugin/default.nix:52:5:
```
   |
52 |     license = licenses.lgpl21;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/desktops/lxqt/lxqt-runner/default.nix:57:5:
```
   |
57 |     license = licenses.lgpl21;
   |     ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/qt-5/mkDerivation.nix:25:5:
```
   |
25 |     enableParallelBuilding = args.enableParallelBuilding or true;
   |     ^
```
