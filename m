From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5-cpp: 1.12.0 -> 1.12.1
Date: Sun, 11 Jul 2021 10:29:57 +0000
Message-ID: <129920.c877776284@nixpkgs.nixlore.dev>
In-Reply-To: <129920@nixpkgs.nixlore.dev>
References: <129920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129920#issuecomment-877776284
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129920` at 2da3c4ad run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages marked as broken and skipped:

- easyeffects
- grass
- gtkd
- odpdown
- openems
- pulseeffects-legacy
- python38Packages.caffe
- python38Packages.datashader
- python38Packages.pygmt
- python38Packages.pyscf
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.tensorflowWithCuda
- python39Packages.caffe
- python39Packages.datashader
- python39Packages.pygmt
- python39Packages.pyscf
- python39Packages.python-csxcad
- python39Packages.python-openems
- python39Packages.tensorflowWithCuda
- qlandkartegt
- siril
- termplay
- tilix

  547 packages skipped due to time constraints:

- EBTKS
- MIDIVisualizer
- adapta-gtk-theme
- alembic
- alfis
- almanah
- apostrophe
- appcsxcad
- aravis
- arcan.arcan
- ...

  4 packages built successfully:

- hdf5
- hdf5-cpp
- hdf5-fortran
- hdf5-threadsafe

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/misc/hdf5/default.nix:58:5:
```
   |
58 |     ./bin-mv.patch
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/hdf5/default.nix:69:3:
```
   |
69 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 129920` at 2da3c4ad run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- googleearth-pro
- grass
- odpdown
- termplay

  1 package failed to build:

- python39Packages.hickle <https://gist.github.com/4b777a6d5ecd60d23241570fd3de5d42>

  720 packages skipped due to time constraints:

- EBTKS
- MIDIVisualizer
- adapta-gtk-theme
- alembic
- alfis
- almanah
- apostrophe
- appcsxcad
- aravis
- arcan.arcan
- ...

  8 packages built successfully:

- h5utils
- hdf5
- hdf5-cpp
- hdf5-fortran
- hdf5-threadsafe
- python39Packages.annoy
- python39Packages.h5py
- python39Packages.keras-applications

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/misc/hdf5/default.nix:58:5:
```
   |
58 |     ./bin-mv.patch
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/hdf5/default.nix:69:3:
```
   |
69 |   meta = {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
