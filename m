From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dask: 2021.03.0 -> 2021.06.1
Date: Mon, 21 Jun 2021 10:05:02 +0000
Message-ID: <127601.c864906941@nixpkgs.nixlore.dev>
In-Reply-To: <127601@nixpkgs.nixlore.dev>
References: <127601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127601#issuecomment-864906941
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127601` at a8bcba66 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- python38Packages.caffe
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.streamz
- python38Packages.stumpy
- python39Packages.caffe
- python39Packages.dask-gateway
- python39Packages.dask-jobqueue
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.streamz

  42 packages failed to build:

- python38Packages.aplpy <https://gist.github.com/35b378219e2ed8ede8446f17c036ed61>
- python38Packages.asdf <https://gist.github.com/2141f6539c357347b0c1cc348e5ba44e>
- python38Packages.batchgenerators <https://gist.github.com/d33b0fda1f94f916425da942c48cc2c4>
- python38Packages.dask <https://gist.github.com/011fd783412e447747d4ff03e8b4218f>
- python38Packages.dask-image <https://gist.github.com/73d2ad329499e92b3bf8d7951fcb410e>
- python38Packages.glymur <https://gist.github.com/e9d4107ad5330fdb5e6c9832de8c4dfe>
- python38Packages.image-match <https://gist.github.com/4df1d0700ab00c276925d30d7c61edef>
- python38Packages.imagecorruptions <https://gist.github.com/c0f0525a4ceb0990237f64f09b67fd2f>
- python38Packages.imgaug <https://gist.github.com/f9dc8aed6a0bf5d7bffffa80ad4d3974>
- python38Packages.pims <https://gist.github.com/39b7b2a360ea5743ada5e0602096632e>
- python38Packages.pyfftw <https://gist.github.com/34435fe8ca619c11c2cf3af362cbbe0d>
- python38Packages.pyregion <https://gist.github.com/4f4910daf379dcec82e6a4693b11bede>
- python38Packages.pytest-astropy <https://gist.github.com/566e6cd7d9c779c06ced31173f19dd45>
- python38Packages.pytest-astropy-header <https://gist.github.com/9a3e5bd34a405558326e465bc95b0f33>
- python38Packages.reproject <https://gist.github.com/e6d71711913182b49268248f9ab3e39c>
- python38Packages.scikitimage <https://gist.github.com/b752434b8fff6accd56d4f05facf2fab>
- python38Packages.slicedimage <https://gist.github.com/8c805f51e3772cbb5f926c506e36743e>
- python38Packages.sparse <https://gist.github.com/1e031c919008c0436d1c05d2353eb42b>
- python38Packages.spectral-cube <https://gist.github.com/b8429b4079eba615b6014819da08cda2>
- python38Packages.stytra <https://gist.github.com/135631ee502d2ac3a2d8c79753678315>
- python38Packages.sunpy <https://gist.github.com/a3868548667d03cfa2cdc29c80973a95>
- python38Packages.tensorly <https://gist.github.com/6515a067dc2531f980d387b28d1aaa45>
- python39Packages.aplpy <https://gist.github.com/0cd8c77a3c0296835250912d5aaf6ab7>
- python39Packages.asdf <https://gist.github.com/8097d5be815ac64f1a378ed1d3d3b245>
- python39Packages.batchgenerators <https://gist.github.com/832d0aff8b7fa7b2793bd0c6274cb139>
- python39Packages.dask <https://gist.github.com/258490fed831ce550731a46a63fbbaec>
- python39Packages.dask-image <https://gist.github.com/c231cdfdfd64434592f3ebfb4c96fc7a>
- python39Packages.glymur <https://gist.github.com/d9d438d90b3a6421aa81206f0b61171a>
- python39Packages.image-match <https://gist.github.com/8c0e30e3def820f691674e97a6f5be14>
- python39Packages.imagecorruptions <https://gist.github.com/0c61ee38c48a37c2a92ddcf300b49bd9>
- python39Packages.imgaug <https://gist.github.com/6614e1937920d186fb7d65715fd1e712>
- python39Packages.intake <https://gist.github.com/dcb631509932a5b298de178c20858fa1>
- python39Packages.pims <https://gist.github.com/e2246062a7d6b26d4042daf654a0e07e>
- python39Packages.pyfftw <https://gist.github.com/e2a0755c3a14a33947dd96ea92c021f4>
- python39Packages.pyregion <https://gist.github.com/318962a1c9161d0d0f810e92f5f3aa35>
- python39Packages.pytest-astropy <https://gist.github.com/e3f0553ab5fe1a4f1d2a4d63161f60b5>
- python39Packages.pytest-astropy-header <https://gist.github.com/6aa4203c1c867f2120b614ac94a144f8>
- python39Packages.reproject <https://gist.github.com/94d42acdb8e99f17d26482882fb805f6>
- python39Packages.scikitimage <https://gist.github.com/1929dde08b50f0f9de3f5783ad7ac74c>
- python39Packages.slicedimage <https://gist.github.com/a65c63c83500345310dcc814b40cb7fd>
- python39Packages.spectral-cube <https://gist.github.com/67f21e42ee87f5f7683939570243c23c>
- python39Packages.sunpy <https://gist.github.com/fffe579c5afa08ae94d9bd62cf40fdf7>

  8 packages skipped due to time constraints:

- python38Packages.clifford
- python38Packages.dask-glm
- python38Packages.intake
- python38Packages.mask-rcnn
- python38Packages.rl-coach
- python39Packages.dask-glm
- python39Packages.mask-rcnn
- python39Packages.rl-coach

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/dask/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 127601` at b2008ab5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.dask-xgboost <https://gist.github.com/4e961a013c7709fb193fa2f3990a9140>
- python39Packages.dask-xgboost <https://gist.github.com/3a317c906e8722695989357b0b52ef0a>

  37 packages skipped due to time constraints:

- python38Packages.asdf
- python38Packages.batchgenerators
- python38Packages.caffe
- python38Packages.clifford
- python38Packages.dask-glm
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.datashader
- python38Packages.imgaug
- python38Packages.mask-rcnn
- ...

  28 packages built successfully:

- python38Packages.aplpy
- python38Packages.dask
- python38Packages.dask-gateway
- python38Packages.dask-image
- python38Packages.dask-mpi
- python38Packages.distributed
- python38Packages.glymur
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.intake
- python38Packages.pims
- python38Packages.pyfftw
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.reproject
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.sparse
- python38Packages.streamz
- python38Packages.tensorly
- python39Packages.dask
- python39Packages.dask-gateway
- python39Packages.dask-mpi
- python39Packages.distributed
- python39Packages.intake
- python39Packages.pyfftw
- python39Packages.streamz

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
