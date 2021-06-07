From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.s3fs: 0.5.2 -> 2021.5.0
Date: Mon, 07 Jun 2021 08:28:19 +0000
Message-ID: <126046.c855720116@nixpkgs.nixlore.dev>
In-Reply-To: <126046@nixpkgs.nixlore.dev>
References: <126046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126046#issuecomment-855720116
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126046` at 844278b0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- python38Packages.caffe
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.spacy-transformers
- python38Packages.streamz
- python38Packages.stumpy
- python39Packages.caffe
- python39Packages.dask-gateway
- python39Packages.dask-jobqueue
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.streamz

  12 packages failed to build:

- python38Packages.dask-image <https://gist.github.com/417aa235a371a8648b7e9d12d9a2f3f8>
- python38Packages.gcsfs <https://gist.github.com/3686f991290055e6afd4bae96bc3c816>
- python38Packages.imgaug <https://gist.github.com/05e554c8da0e1e1b873b87214d23f76a>
- python38Packages.mask-rcnn <https://gist.github.com/5c9e34b86277ff00ae93bc9f8206fd12>
- python38Packages.rl-coach <https://gist.github.com/317b22cc17d831cd2c8e52e85db49e2e>
- python38Packages.sunpy <https://gist.github.com/fc6bd11db4c737360c3c01b63dc0215d>
- python39Packages.dask-image <https://gist.github.com/4de88fa3975691cd2542deeeeb32ed1b>
- python39Packages.gcsfs <https://gist.github.com/2eab0f984f9020d00e5361e14c36b30d>
- python39Packages.imgaug <https://gist.github.com/5d79536309438ec811ebeb6d89f28a1b>
- python39Packages.mask-rcnn <https://gist.github.com/12a0c7562fc0428ce5eb39a3b0553aff>
- python39Packages.rl-coach <https://gist.github.com/2336b62253657a00973ee53f5ef0be9d>
- python39Packages.sunpy <https://gist.github.com/4393f498c7c46a756c5a9edb23301bf4>

  3 packages skipped due to time constraints:

- python38Packages.clifford
- python38Packages.dask-glm
- python39Packages.dask-glm

  51 packages built successfully:

- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.batchgenerators
- python38Packages.dask
- python38Packages.datasets
- python38Packages.fsspec
- python38Packages.glymur
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.intake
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
- python38Packages.spectral-cube
- python38Packages.stytra
- python38Packages.tensorly
- python38Packages.tokenizers
- python38Packages.transformers
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.batchgenerators
- python39Packages.dask
- python39Packages.datasets
- python39Packages.fsspec
- python39Packages.glymur
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.intake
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
- python39Packages.spectral-cube
- python39Packages.tokenizers
- python39Packages.transformers

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126046` at 844278b0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- python38Packages.dask-jobqueue <https://gist.github.com/54484559cff4eb2b1eda44bf1ecaf9cb>
- python38Packages.dask-xgboost <https://gist.github.com/e6ff5165c4d3690472fd5b10b89743ff>
- python38Packages.gcsfs <https://gist.github.com/4fd13ba229a5a25d6453006e793137ea>
- python38Packages.imgaug <https://gist.github.com/19ed45244dd7f50cfcf1c323408c46bb>
- python38Packages.mask-rcnn <https://gist.github.com/7e9bd6b53a7388b9f10cdf967d3edd0c>
- python38Packages.rl-coach <https://gist.github.com/a4ad0fa045615e63722e0f7081966798>
- python38Packages.sunpy <https://gist.github.com/d0b19941ef464518839a8a3089fca010>
- python39Packages.dask-jobqueue <https://gist.github.com/6754e0b5e8fdfa6f1fba701b35019362>
- python39Packages.dask-xgboost <https://gist.github.com/9f91da698b7e9020364f2f9acefac423>
- python39Packages.gcsfs <https://gist.github.com/cc5cd7ea82bb53bb8c937554225c7b2a>
- python39Packages.imgaug <https://gist.github.com/2e197b5a909f72d6ce431b8957016dea>
- python39Packages.mask-rcnn <https://gist.github.com/16aeb513ee069ca336821c2a8e8fece7>
- python39Packages.rl-coach <https://gist.github.com/1b5f5bb871e04e767aed7c49486035c6>
- python39Packages.sunpy <https://gist.github.com/8a8126a57ceb0adfe7661d644a2446a9>

  11 packages skipped due to time constraints:

- python38Packages.caffe
- python38Packages.clifford
- python38Packages.dask-glm
- python38Packages.dask-ml
- python38Packages.datashader
- python38Packages.spacy-transformers
- python38Packages.spectral-cube
- python38Packages.stumpy
- python39Packages.caffe
- python39Packages.dask-glm
- ...

  59 packages built successfully:

- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.batchgenerators
- python38Packages.dask
- python38Packages.dask-gateway
- python38Packages.dask-image
- python38Packages.dask-mpi
- python38Packages.datasets
- python38Packages.distributed
- python38Packages.fsspec
- python38Packages.glymur
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.intake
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
- python38Packages.streamz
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
- python39Packages.fsspec
- python39Packages.glymur
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.intake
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
- python39Packages.streamz
- python39Packages.tokenizers
- python39Packages.transformers

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
