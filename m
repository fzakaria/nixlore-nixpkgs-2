From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: 3.4.8 -> 3.4.15
Date: Wed, 15 Sep 2021 08:04:17 +0000
Message-ID: <137932.c919793377@nixpkgs.nixlore.dev>
In-Reply-To: <137932@nixpkgs.nixlore.dev>
References: <137932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137932#issuecomment-919793377
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137932` at 7f018df2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python38Packages.caffe
- python38Packages.stytra
- python39Packages.caffe
- python39Packages.stytra

  2 packages failed to build:

- shotcut <https://gist.github.com/fcd70fd20f9c9b7e2c5192f127d73675>
- synfigstudio <https://gist.github.com/a532ac6e3a0c380a147de1a74d966871>

  28 packages skipped due to time constraints:

- caffe
- gimpPlugins.gmic (glimpsePlugins.gmic)
- gmic-qt
- libsForQt5.kdenlive (libsForQt515.kdenlive ,plasma5Packages.kdenlive)
- libsForQt512.kdenlive
- libsForQt514.kdenlive
- manim
- mxnet
- python38Packages.imagecorruptions
- python38Packages.imantics
- ...

  8 packages built successfully:

- gmic-qt-krita
- haskellPackages.opencv
- haskellPackages.opencv-extra
- libsForQt5.mlt (libsForQt515.mlt ,plasma5Packages.mlt)
- libsForQt512.mlt
- libsForQt514.mlt
- opencv3 (opencv3WithoutCuda)
- waifu2x-converter-cpp

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/opencv/3.x.nix:2:20:
```
  |
2 | , fetchFromGitHub, fetchpatch
  |                    ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
