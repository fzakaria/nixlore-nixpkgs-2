From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Small updates
Date: Mon, 08 Feb 2021 01:27:35 +0000
Message-ID: <112352.c774811260@nixpkgs.nixlore.dev>
In-Reply-To: <112352@nixpkgs.nixlore.dev>
References: <112352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112352#issuecomment-774811260
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112352` at a865ec21 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- lxpanel <https://gist.github.com/edae19bd229845006b9dcd4d984eceba>

  13 packages built:

- jgmenu <https://gist.github.com/d093725da084f90fc4d50ec6f4521b18>
- libfm <https://gist.github.com/6e9f1e914a998ba3ea715ab29ba02b67>
- libfm-extra <https://gist.github.com/56062d2f6e3d754af5fe242541a5e5ee>
- lxqt.libfm-qt <https://gist.github.com/effd9b6fc8db9953b39a910844641fff>
- lxqt.lximage-qt <https://gist.github.com/fbd1e49cb0a5075e3dd74c27125507d3>
- lxqt.lxqt-archiver <https://gist.github.com/55718e4d8d16492ed1286e9850d9c337>
- lxqt.lxqt-panel <https://gist.github.com/9da4dd8b862ee8a5f57dd7a5ad63d86b>
- lxqt.lxqt-qtplugin <https://gist.github.com/bb0a070cc5109a29ad280edfd2bfe173>
- lxqt.lxqt-runner <https://gist.github.com/5c8110b97bb404358804a9ff90570606>
- pcmanfm-qt <https://gist.github.com/90963b82b260642b36b7d6d7f111ca27> (lxqt.pcmanfm-qt)
- menu-cache <https://gist.github.com/10277508d62d65887ce1f93849d63b14>
- openbox-menu <https://gist.github.com/048bf1d84790b97594c0dc0211b280dc>
- pcmanfm <https://gist.github.com/fd1408a4603fe245153a44f25857ff11>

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
