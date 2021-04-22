From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeimage: fix for darwin
Date: Thu, 22 Apr 2021 01:32:34 +0000
Message-ID: <120124.c824470865@nixpkgs.nixlore.dev>
In-Reply-To: <120124@nixpkgs.nixlore.dev>
References: <120124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120124#issuecomment-824470865
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120124` at d9dadab0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- colmapWithCuda
- forge

  7 packages failed to build:

- cegui <https://gist.github.com/4b9ef11efd6322f34f73bbb931d5546c>
- navit <https://gist.github.com/cc611130c1287a7c463d9480911248b5>
- ogre <https://gist.github.com/435193692b62af1602d857fd487094f0>
- ogre1_10 <https://gist.github.com/8e19986c3bb3f0b5cd6c7b7299bee0e1>
- ogre1_9 <https://gist.github.com/c4b567e66495bbe25180407aa874b41e>
- ogrepaged <https://gist.github.com/581987ed37b78eaad004a1a073df77e4>
- opendungeons <https://gist.github.com/59a8d7a12f9d56cc5971fa4e89e40880>

  13 packages skipped due to time constraints:

- arrayfire
- colmap
- cq-editor
- emulationstation
- horizon-eda
- inkcut
- opencascade
- python38Packages.enamlx
- python38Packages.pythonocc-core
- python39Packages.enamlx
- ...

  4 packages built successfully:

- freeimage
- imv
- pgf_graphics
- posterazor

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120124` at d9dadab0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- navit <https://gist.github.com/4f280bc0f7ca57134933559ef37744ba>

  19 packages skipped due to time constraints:

- arrayfire
- colmap
- colmapWithCuda
- cq-editor
- emulationstation
- forge
- horizon-eda
- inkcut
- inkscape-extensions.inkcut
- opencascade
- ...

  14 packages built successfully:

- cegui
- freeimage
- gamecube-tools
- imv
- megacmd
- ogre
- ogre1_10
- ogre1_9
- ogrepaged
- openxray
- perceptualdiff
- pgf_graphics
- posterazor
- rucksack

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
