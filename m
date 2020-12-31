From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvmaf: 1.5.3 -> 2.1.0
Date: Thu, 31 Dec 2020 14:00:28 +0000
Message-ID: <108002.c752965429@nixpkgs.nixlore.dev>
In-Reply-To: <108002@nixpkgs.nixlore.dev>
References: <108002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108002#issuecomment-752965429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review. If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108002` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- libsForQt512.kdenlive
- libsForQt514.kdenlive
- python37Packages.baselines
- python37Packages.rl-coach

30 packages built:

- MIDIVisualizer
- ffmpeg-full
- handbrake
- hydron
- libsForQt5.kdenlive (kdeApplications.kdenlive ,libsForQt515.kdenlive)
- libvmaf
- liquidsoap
- manim
- olive-editor
- printrun
- python37Packages.gym
- python37Packages.moderngl-window
- python37Packages.pydub
- python37Packages.pyglet
- python37Packages.pytmx
- python37Packages.roboschool
- python38Packages.gym
- python38Packages.moderngl-window
- python38Packages.pydub
- python38Packages.pyglet
- python38Packages.pytmx
- python38Packages.roboschool
- python39Packages.gym
- python39Packages.moderngl-window
- python39Packages.pydub
- python39Packages.pyglet
- python39Packages.pytmx
- python39Packages.roboschool
- soundkonverter
- webcamoid

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

ffmpeg-full.log:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/ffmpeg-full/default.nix:473:5:
```
    |
473 |     license = (
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

handbrake.log:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/video/handbrake/default.nix:145:5:
```
    |
145 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

liquidsoap.log:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/audio/liquidsoap/full.nix:71:5:
```
   |
71 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

olive-editor.log:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/video/olive-editor/default.nix:34:5:
```
   |
34 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

soundkonverter.log:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/soundkonverter/default.nix:77:5:
```
   |
77 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
[1;33mwarning: unnecessary-parallel-building[0m
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/qt-5/mkDerivation.nix:25:5:
```
   |
25 |     enableParallelBuilding = args.enableParallelBuilding or true;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md
