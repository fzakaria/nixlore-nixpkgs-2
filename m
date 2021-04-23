From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dask: fix sandboxed builds
Date: Fri, 23 Apr 2021 09:10:19 +0000
Message-ID: <120310.c825519346@nixpkgs.nixlore.dev>
In-Reply-To: <120310@nixpkgs.nixlore.dev>
References: <120310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120310#issuecomment-825519346
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120310` at 031a8b7e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- python38Packages.clifford
- python38Packages.dask-jobqueue
- python38Packages.dask-xgboost
- python38Packages.rl-coach
- python39Packages.dask-jobqueue
- python39Packages.dask-xgboost
- python39Packages.rl-coach

  16 packages skipped due to time constraints:

- python38Packages.caffe
- python38Packages.dask-glm
- python38Packages.dask-ml
- python38Packages.datashader
- python38Packages.imgaug
- python38Packages.intake
- python38Packages.mask-rcnn
- python38Packages.spectral-cube
- python38Packages.stumpy
- python38Packages.sunpy
- ...

  46 packages built successfully:

- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.batchgenerators
- python38Packages.dask
- python38Packages.dask-gateway
- python38Packages.dask-image
- python38Packages.dask-mpi
- python38Packages.distributed
- python38Packages.glymur
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.pims
- python38Packages.pyfftw
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.radio_beam
- python38Packages.reproject
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.sparse
- python38Packages.streamz
- python38Packages.stytra
- python38Packages.tensorly
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.batchgenerators
- python39Packages.dask
- python39Packages.dask-gateway
- python39Packages.dask-image
- python39Packages.dask-mpi
- python39Packages.distributed
- python39Packages.glymur
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.intake
- python39Packages.pims
- python39Packages.pyfftw
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.radio_beam
- python39Packages.reproject
- python39Packages.scikitimage
- python39Packages.slicedimage
- python39Packages.streamz

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/dask/default.nix:55:15:
```
   |
55 |   patches = [ ./0001-guard-blocksize-inference-logic.patch ];
   |               ^
```
