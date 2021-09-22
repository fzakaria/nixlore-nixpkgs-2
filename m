From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyspnego: 0.1.6 -> 0.2.0
Date: Wed, 22 Sep 2021 10:10:03 +0000
Message-ID: <138922.c924785559@nixpkgs.nixlore.dev>
In-Reply-To: <138922@nixpkgs.nixlore.dev>
References: <138922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138922#issuecomment-924785559
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138922` at cf8ce8f2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

- python38Packages.dask-image <https://gist.github.com/b448c787c181bff8bd7d591d818960b0>
- python39Packages.dask-image <https://gist.github.com/904def4fddd4dd18fcb4a3bada26fefe>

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

  59 packages built successfully:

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
- python38Packages.pyspnego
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
- python39Packages.pyspnego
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

Result of `nixpkgs-review pr 138922` at cf8ce8f2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.dask-jobqueue <https://gist.github.com/b7c3a56dfe87906266ae749b2f8eaf56>
- python38Packages.rl-coach <https://gist.github.com/d8bec07a12c13bacbe943ebf576e5498>
- python39Packages.dask-jobqueue <https://gist.github.com/300e50b4ddbb07111fabb752fcdc1b80>
- python39Packages.rl-coach <https://gist.github.com/b8b56c8588f044f230460143bc58b2a4>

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

  69 packages built successfully:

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
- python38Packages.pyspnego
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
- python39Packages.pyspnego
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
