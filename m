From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.fsspec: 2021.07.0 -> 2021.08.1, python3Packages.gcsfs: 2021.07.0 -> 2021.08.1
Date: Fri, 10 Sep 2021 20:51:09 +0000
Message-ID: <137276.c917203112@nixpkgs.nixlore.dev>
In-Reply-To: <137276@nixpkgs.nixlore.dev>
References: <137276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137276#issuecomment-917203112
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137276` at ccc1ed0b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages marked as broken and skipped:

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
- python39Packages.dask-ml
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.datashader
- python39Packages.spacy-transformers
- python39Packages.streamz
- python39Packages.stumpy

  45 packages failed to build:

- python38Packages.aplpy <https://gist.github.com/04ece3938ef55f46ec562a6bc907611b>
- python38Packages.asdf <https://gist.github.com/1a9078f12324447a6a049dc2ec3cbfb8>
- python38Packages.batchgenerators <https://gist.github.com/f2d7d6174c4ab01969be4a8565208376>
- python38Packages.dask <https://gist.github.com/5c10d813a037a979742daa3b49e71f77>
- python38Packages.dask-image <https://gist.github.com/bd51c29099ce43a43364e317177027b5>
- python38Packages.glymur <https://gist.github.com/f82cc30882fee252934cd9f3efcd161e>
- python38Packages.image-match <https://gist.github.com/8b1b684882ad841db1767439b2ef96b5>
- python38Packages.imagecorruptions <https://gist.github.com/bb67e50062f2954b0ed11b52b90087ee>
- python38Packages.imgaug <https://gist.github.com/3acf9befbe0e518054c86048e146a231>
- python38Packages.pims <https://gist.github.com/6ddecfefcc302058b0d9e8cf3cd10186>
- python38Packages.pyfftw <https://gist.github.com/a9910b88856c7018f7396e0a29e9da5b>
- python38Packages.pyregion <https://gist.github.com/c5eb5110b05d46598954f048c29fa980>
- python38Packages.pytest-astropy <https://gist.github.com/8fb48f24a7c34892f9f723beba7b3e62>
- python38Packages.pytest-astropy-header <https://gist.github.com/11ad378b093b588858df9b6ce68493e9>
- python38Packages.reproject <https://gist.github.com/5a588577384b75d2a691998cd54c1302>
- python38Packages.s3fs <https://gist.github.com/ae2b4f19e276d168e79086135e9a1f75>
- python38Packages.scikitimage <https://gist.github.com/bcedfb819c2e19fcc94fee49270405bd>
- python38Packages.slicedimage <https://gist.github.com/d5771f35253da431594df8b11c8adeee>
- python38Packages.sparse <https://gist.github.com/7b757d8209b9d24a56407927aa88e01c>
- python38Packages.stytra <https://gist.github.com/ce69ec777db763d626fb5d505bc978e8>
- python38Packages.sunpy <https://gist.github.com/69904f8db552c3a31ca57c52c6c5e5e4>
- python38Packages.tensorly <https://gist.github.com/403ee339f21c1d587cf2e1e41beff1c4>
- python39Packages.aplpy <https://gist.github.com/00caffeb0d1ca387e71b1878f6de2c52>
- python39Packages.asdf <https://gist.github.com/de46847a0b90dd3bb3fa4c2d00886174>
- python39Packages.batchgenerators <https://gist.github.com/e91d5d2ce839c33dea595a407e8514ea>
- python39Packages.dask <https://gist.github.com/7f85316d2414f820c67d9d9b8a8a064a>
- python39Packages.dask-image <https://gist.github.com/6604d349afc40b01e7c29c94598d78b2>
- python39Packages.glymur <https://gist.github.com/1ac2dce128eed0eded34d084ea0abcaf>
- python39Packages.image-match <https://gist.github.com/6d98e9f58da901e0a266b70433079e6f>
- python39Packages.imagecorruptions <https://gist.github.com/b93da1107394e52fe17c5821ff1175cc>
- python39Packages.imgaug <https://gist.github.com/cd0236ae6eba1198dca4d61f14db1d9d>
- python39Packages.intake <https://gist.github.com/4258015f31d520caabeb023d43d55c03>
- python39Packages.pims <https://gist.github.com/44647057b745e5ab6f7b2803dd33b89c>
- python39Packages.pyfftw <https://gist.github.com/0af5d7580f2ac3f7e0797bbfc3489afb>
- python39Packages.pyregion <https://gist.github.com/31d091d19f0ef77fac0540aaa2aa1a20>
- python39Packages.pytest-astropy <https://gist.github.com/a71708c23fb100baac24c356e648ff39>
- python39Packages.pytest-astropy-header <https://gist.github.com/3741eee17ee4c2a44e43704e8c8d9392>
- python39Packages.reproject <https://gist.github.com/07753cdc561fb76bbc1e06f63585e27a>
- python39Packages.s3fs <https://gist.github.com/7f05f6174b712343d4e01076ada4b77a>
- python39Packages.scikitimage <https://gist.github.com/9fa26c46d832818cc4f1d9320019e68e>
- python39Packages.slicedimage <https://gist.github.com/4e994b6d3142e5cf28f71272c0e8ef40>
- python39Packages.sparse <https://gist.github.com/714797682f5e4c735fa59dd255e29a28>
- python39Packages.stytra <https://gist.github.com/8fb58fe0328ddd98ceb971f55c111344>
- python39Packages.sunpy <https://gist.github.com/17f2b07e7e97a8fe99bb697a655984f2>
- python39Packages.tensorly <https://gist.github.com/2772014c55ab89f482c528d48b70f54a>

  12 packages skipped due to time constraints:

- python38Packages.clifford
- python38Packages.dask-glm
- python38Packages.intake
- python38Packages.mask-rcnn
- python38Packages.rl-coach
- python38Packages.spectral-cube
- python39Packages.clifford
- python39Packages.dask-glm
- python39Packages.mask-rcnn
- python39Packages.rl-coach
- ...

  12 packages built successfully:

- python38Packages.datasets
- python38Packages.fastparquet
- python38Packages.fsspec
- python38Packages.gcsfs
- python38Packages.tokenizers
- python38Packages.transformers
- python39Packages.datasets
- python39Packages.fastparquet
- python39Packages.fsspec
- python39Packages.gcsfs
- python39Packages.tokenizers
- python39Packages.transformers

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137276` at ccc1ed0b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  56 packages failed to build:

- python38Packages.aplpy <https://gist.github.com/b0150f6655c9967c87d4d040ae10f823>
- python38Packages.asdf <https://gist.github.com/8420492fc7fe0527cf432cedc65c0137>
- python38Packages.batchgenerators <https://gist.github.com/821a65976d80481be5d12283aac7d7a7>
- python38Packages.dask <https://gist.github.com/dd5d7e48373810a2e16efd0578ad645b>
- python38Packages.dask-gateway <https://gist.github.com/b2087e9a9873e69f758eeea289608d9a>
- python38Packages.dask-image <https://gist.github.com/0c796349ea782a5ec7e9b67a0900d94d>
- python38Packages.dask-jobqueue <https://gist.github.com/622184854063e7ae2af53913f3b860f2>
- python38Packages.dask-mpi <https://gist.github.com/4240f07b06b19ad1e4e8fc2a4577b1f4>
- python38Packages.dask-xgboost <https://gist.github.com/5b02530af44214f04dc8b3959540dd84>
- python38Packages.distributed <https://gist.github.com/af6bc425fbe695d3d1ce30373bd61d55>
- python38Packages.glymur <https://gist.github.com/1b14adac890c497fe7bf1a6dcb81ac96>
- python38Packages.image-match <https://gist.github.com/b38627fcd9001da33a47f52de320f52c>
- python38Packages.imagecorruptions <https://gist.github.com/d04149ea8aa8d7c46fcdde5bb57053d7>
- python38Packages.imgaug <https://gist.github.com/e8813e20ad78bd3defb9a219be90c99e>
- python38Packages.pims <https://gist.github.com/7120b0e2070e2a695b020561e2391105>
- python38Packages.pyfftw <https://gist.github.com/bc7c89978505d25d4a9f00fec2656908>
- python38Packages.pyregion <https://gist.github.com/2c01faf95a604be88f26f4c14c22bd50>
- python38Packages.pytest-astropy <https://gist.github.com/7d9072d6387ce01986f3e71f1b65e8bc>
- python38Packages.pytest-astropy-header <https://gist.github.com/7161ba254ff749ddccf6054726e20604>
- python38Packages.reproject <https://gist.github.com/33ee017c7c545b3bcda22387a4ca19d9>
- python38Packages.s3fs <https://gist.github.com/1fe7e2f0b77a95ab541a67d44a1631b2>
- python38Packages.scikitimage <https://gist.github.com/6564d6c0f70ec1ad7b699e655a9f087c>
- python38Packages.slicedimage <https://gist.github.com/abcaed3fd715de835d774918e31e8259>
- python38Packages.sparse <https://gist.github.com/fbf0c18b9c5c98e91cf6f8b6caf95062>
- python38Packages.streamz <https://gist.github.com/874781bcd7ea27bd029cbf69d8d9ed41>
- python38Packages.stytra <https://gist.github.com/e263c9708efd199d504bba6a1567f81f>
- python38Packages.sunpy <https://gist.github.com/0146a4a392b333c8d5ba4892263f28a6>
- python38Packages.tensorly <https://gist.github.com/4c9e715a4b8d99633c38e656c020d628>
- python39Packages.aplpy <https://gist.github.com/4d51aa442c744a91106aa9bbdc8edaf9>
- python39Packages.asdf <https://gist.github.com/454aa2db256fb281236a6fd779c2aa31>
- python39Packages.batchgenerators <https://gist.github.com/4a3e4eae3e0698aa023209b9608dc400>
- python39Packages.dask <https://gist.github.com/0189ad395574d84498b8b8b73cb02aab>
- python39Packages.dask-gateway <https://gist.github.com/4f34767da1408552767397eaf9be3c93>
- python39Packages.dask-image <https://gist.github.com/9266b93fa55562d6172e937bd4a30f69>
- python39Packages.dask-jobqueue <https://gist.github.com/48c43d5f5b77d238ad6dd8d570f58c85>
- python39Packages.dask-mpi <https://gist.github.com/d5e1e2d12d9fb74bd53420dfd7071b7e>
- python39Packages.dask-xgboost <https://gist.github.com/da516e471ea0347db2e80f9c16a1f70e>
- python39Packages.distributed <https://gist.github.com/9a2b4835dad4e0f00625d1572a68f271>
- python39Packages.glymur <https://gist.github.com/90cd1799ecee71b99fdd53431201f093>
- python39Packages.image-match <https://gist.github.com/23c2c4224d82ca7a8d22b8fbb97314bb>
- python39Packages.imagecorruptions <https://gist.github.com/154e5aee9913b16ce105d47fad97a482>
- python39Packages.intake <https://gist.github.com/7111fc50f8606cae70046a158ee1bf1c>
- python39Packages.pims <https://gist.github.com/94fcc97c4ded2adcc62fdd602745dc81>
- python39Packages.pyfftw <https://gist.github.com/baf8004ba87e138d9dd0fb4db4f8016f>
- python39Packages.pyregion <https://gist.github.com/ec5c7db6ee81b1bd9709f4b0194425c6>
- python39Packages.pytest-astropy <https://gist.github.com/ffe606f0b4f565c0a9577759f9e8d72a>
- python39Packages.pytest-astropy-header <https://gist.github.com/48046163a4911925e3b655e155234cf1>
- python39Packages.reproject <https://gist.github.com/1b641e47a66f611131194d776d15ede3>
- python39Packages.s3fs <https://gist.github.com/b55ff162e32380cb687f98336b2311e1>
- python39Packages.scikitimage <https://gist.github.com/244a0044a5d15a9cd24376ed28b1920b>
- python39Packages.slicedimage <https://gist.github.com/dd1af277f22557a93f9f6e748e7bff52>
- python39Packages.sparse <https://gist.github.com/4b690ea5762fa95e118b3d49eb1f6615>
- python39Packages.streamz <https://gist.github.com/add11009413f780ba4c84499373ac430>
- python39Packages.stytra <https://gist.github.com/1c1f6928ed7f301baf1851d13ab5f931>
- python39Packages.sunpy <https://gist.github.com/f37b34d2aeae19acea1f75957be1f77e>
- python39Packages.tensorly <https://gist.github.com/81f2966b4d84b840fa42d6f80c84c43d>

  26 packages skipped due to time constraints:

- python38Packages.caffe
- python38Packages.clifford
- python38Packages.dask-glm
- python38Packages.dask-ml
- python38Packages.datasets
- python38Packages.datashader
- python38Packages.intake
- python38Packages.mask-rcnn
- python38Packages.rl-coach
- python38Packages.spacy-transformers
- ...

  9 packages built successfully:

- python38Packages.fastparquet
- python38Packages.fsspec
- python38Packages.gcsfs
- python39Packages.datasets
- python39Packages.fastparquet
- python39Packages.fsspec
- python39Packages.gcsfs
- python39Packages.tokenizers
- python39Packages.transformers

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
