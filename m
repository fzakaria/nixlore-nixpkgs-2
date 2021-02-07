From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfm: 1.3.1 -> 1.3.2
Date: Sun, 07 Feb 2021 14:51:22 +0000
Message-ID: <112306.c774687046@nixpkgs.nixlore.dev>
In-Reply-To: <112306@nixpkgs.nixlore.dev>
References: <112306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112306#issuecomment-774687046
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112306` at 99a0b479 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built:

- jgmenu <https://gist.github.com/e0c7a183f7b39b871146e5131e0fcef6>
- libfm <https://gist.github.com/e24a1e01b118309dbd2cb5339224a610>
- libfm-extra <https://gist.github.com/3aff7056f18c7ee1d10adcb551e259d6>
- lxpanel <https://gist.github.com/7129e4c4d93019c8cc0eaf909c0e286b>
- lxqt.libfm-qt <https://gist.github.com/cee3e9041e3d418fac78e719d259271c>
- lxqt.lximage-qt <https://gist.github.com/c00c06a852a5606eb6ce1a1c7ec0edaa>
- lxqt.lxqt-archiver <https://gist.github.com/3a6257eba8dfe77a38e9e269f5b1bcdb>
- lxqt.lxqt-panel <https://gist.github.com/ddf6c33a8c8511bbdc324ec98d4bd550>
- lxqt.lxqt-qtplugin <https://gist.github.com/b4d822c27f857b30a4e35e6f06a3edb6>
- lxqt.lxqt-runner <https://gist.github.com/bf0df7f849e1ba71ad6b7d9848a3d9e8>
- pcmanfm-qt <https://gist.github.com/bd24a899f7f6d37e22c85d74bbe844d5> (lxqt.pcmanfm-qt)
- menu-cache <https://gist.github.com/ca419f6248d15495cf07976534b1ce7f>
- openbox-menu <https://gist.github.com/328fee38c6574804ce75a5c08d70158f>
- pcmanfm <https://gist.github.com/9b7e50a7a39657ca7985d25528808f3f>

  13 warnings produced:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/openbox-menu/default.nix:15:15:
```
   |
15 |   patches = [ ./with-svg.patch ];
   |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/openbox-menu/default.nix:17:3:
```
   |
17 |   installPhase = "make install prefix=$out";
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/jgmenu/default.nix:63:5:
```
   |
63 |     license = licenses.gpl2;
   |     ^
```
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

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/openbox-menu/default.nix:27:5:
```
   |
27 |     license = lib.licenses.gpl3;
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
