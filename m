From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dask: disable network tests
Date: Mon, 26 Apr 2021 18:54:05 +0000
Message-ID: <120764.c827069152@nixpkgs.nixlore.dev>
In-Reply-To: <120764@nixpkgs.nixlore.dev>
References: <120764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120764#issuecomment-827069152
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120764` at 4fb24146 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- python38Packages.caffe
- python38Packages.clifford
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.rl-coach
- python38Packages.streamz
- ...

  14 packages failed to build:

- python38Packages.aplpy <https://gist.github.com/e86c62281da06048f997557eee04a3f3>
- python38Packages.asdf <https://gist.github.com/3f6ce392439b17a512947cdc9ed0408d>
- python38Packages.dask-image <https://gist.github.com/e111af2179ba314bed8cbc89b87284bd>
- python38Packages.pyregion <https://gist.github.com/94d8fc632f0787805ff5cfe70a840f22>
- python38Packages.pytest-astropy <https://gist.github.com/7bd2da11a97fc520c3207e9f53a64753>
- python38Packages.radio_beam <https://gist.github.com/6a4ae189d0f8ee5063d2f1f791f73830>
- python38Packages.reproject <https://gist.github.com/71dcb2cd41816c1095a53925fb2b7089>
- python39Packages.aplpy <https://gist.github.com/9fabef9145d89e6dd30b508f176676d9>
- python39Packages.asdf <https://gist.github.com/c6740f5e8bf3a48769a49c2a8f15ce89>
- python39Packages.dask-image <https://gist.github.com/83529600766f72455bae8251dc8063d9>
- python39Packages.pyregion <https://gist.github.com/0271bbd8a8bbf68c15ff14e9231f79db>
- python39Packages.pytest-astropy <https://gist.github.com/eb17ac86063a6f3797921e31b7e92f2f>
- python39Packages.radio_beam <https://gist.github.com/040152baa0e2b7bc5a58c0f3d5249869>
- python39Packages.reproject <https://gist.github.com/50acb859119277fe9f51b622644531af>

  10 packages skipped due to time constraints:

- python38Packages.dask-glm
- python38Packages.imgaug
- python38Packages.mask-rcnn
- python38Packages.spectral-cube
- python38Packages.sunpy
- python39Packages.dask-glm
- python39Packages.imgaug
- python39Packages.mask-rcnn
- python39Packages.spectral-cube
- python39Packages.sunpy

  25 packages built successfully:

- python38Packages.batchgenerators
- python38Packages.dask
- python38Packages.glymur
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.intake
- python38Packages.pims
- python38Packages.pyfftw
- python38Packages.pytest-astropy-header
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.sparse
- python38Packages.stytra
- python38Packages.tensorly
- python39Packages.batchgenerators
- python39Packages.dask
- python39Packages.glymur
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.intake
- python39Packages.pims
- python39Packages.pyfftw
- python39Packages.pytest-astropy-header
- python39Packages.scikitimage
- python39Packages.slicedimage

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
