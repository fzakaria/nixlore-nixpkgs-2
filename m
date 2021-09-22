From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.smbprotocol: 1.6.2 -> 1.7.0
Date: Wed, 22 Sep 2021 21:35:14 +0000
Message-ID: <139003.c925347879@nixpkgs.nixlore.dev>
In-Reply-To: <139003@nixpkgs.nixlore.dev>
References: <139003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139003#issuecomment-925347879
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139003` at e78b3161 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- python38Packages.caffe
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- python38Packages.spacy-transformers
- python38Packages.streamz
- python38Packages.stumpy
- python39Packages.caffe
- python39Packages.dask-gateway
- python39Packages.dask-jobqueue
- python39Packages.dask-ml
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.spacy-transformers
- python39Packages.streamz
- python39Packages.stumpy

  2 packages failed to build:

- python38Packages.dask-image <https://gist.github.com/7b63877870672fe352d55b5947967d7f>
- python39Packages.dask-image <https://gist.github.com/9c61ad4e5044aeadd77929896225c882>

  12 packages skipped due to time constraints:

- python38Packages.clifford
- python38Packages.dask-glm
- python38Packages.imgaug
- python38Packages.mask-rcnn
- python38Packages.rl-coach
- python38Packages.spectral-cube
- python39Packages.clifford
- python39Packages.dask-glm
- python39Packages.mask-rcnn
- python39Packages.rl-coach
- ...

  57 packages built successfully:

- intensity-normalization (python39Packages.intensity-normalization)
- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.batchgenerators
- python38Packages.dask
- python38Packages.datasets
- python38Packages.fastparquet
- python38Packages.fsspec
- python38Packages.gcsfs
- python38Packages.glymur
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.intake-parquet
- python38Packages.intensity-normalization
- python38Packages.pims
- python38Packages.pyfftw
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.reproject
- python38Packages.s3fs
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.smbprotocol
- python38Packages.sparse
- python38Packages.sunpy
- python38Packages.tensorly
- python38Packages.tokenizers
- python38Packages.transformers
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.batchgenerators
- python39Packages.dask
- python39Packages.datasets
- python39Packages.fastparquet
- python39Packages.fsspec
- python39Packages.gcsfs
- python39Packages.glymur
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.imgaug
- python39Packages.intake-parquet
- python39Packages.pims
- python39Packages.pyfftw
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.reproject
- python39Packages.s3fs
- python39Packages.scikitimage
- python39Packages.slicedimage
- python39Packages.smbprotocol
- python39Packages.sparse
- python39Packages.sunpy
- python39Packages.tensorly
- python39Packages.tokenizers
- python39Packages.transformers

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139003` at e78b3161 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.dask-jobqueue <https://gist.github.com/7e9cabdc5e423050a556017d3d8e7ac7>
- python38Packages.rl-coach <https://gist.github.com/afeaf10ef9fe9dbf65a976cec644a862>
- python39Packages.dask-jobqueue <https://gist.github.com/c96f8fdcecd91ca4171f271d7a47f753>
- python39Packages.rl-coach <https://gist.github.com/cb7030598cc4db69d1b0ba074dcbd187>

  26 packages skipped due to time constraints:

- python38Packages.caffe
- python38Packages.clifford
- python38Packages.dask-glm
- python38Packages.dask-ml
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.intake
- python38Packages.spacy-transformers
- python38Packages.spectral-cube
- python38Packages.streamz
- ...

  67 packages built successfully:

- intensity-normalization (python39Packages.intensity-normalization)
- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.batchgenerators
- python38Packages.dask
- python38Packages.dask-gateway
- python38Packages.dask-image
- python38Packages.dask-mpi
- python38Packages.datasets
- python38Packages.distributed
- python38Packages.fastparquet
- python38Packages.fsspec
- python38Packages.gcsfs
- python38Packages.glymur
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.imgaug
- python38Packages.intake-parquet
- python38Packages.intensity-normalization
- python38Packages.mask-rcnn
- python38Packages.pims
- python38Packages.pyfftw
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.reproject
- python38Packages.s3fs
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.smbprotocol
- python38Packages.sparse
- python38Packages.stytra
- python38Packages.tensorly
- python38Packages.tokenizers
- python38Packages.transformers
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.batchgenerators
- python39Packages.dask
- python39Packages.dask-gateway
- python39Packages.dask-image
- python39Packages.dask-mpi
- python39Packages.datasets
- python39Packages.distributed
- python39Packages.fastparquet
- python39Packages.fsspec
- python39Packages.gcsfs
- python39Packages.glymur
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.intake-parquet
- python39Packages.pims
- python39Packages.pyfftw
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.reproject
- python39Packages.s3fs
- python39Packages.scikitimage
- python39Packages.slicedimage
- python39Packages.smbprotocol
- python39Packages.sparse
- python39Packages.stytra
- python39Packages.sunpy
- python39Packages.tensorly
- python39Packages.tokenizers
- python39Packages.transformers

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
