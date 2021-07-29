From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.smbprotocol: 1.5.1 -> 1.6.1
Date: Thu, 29 Jul 2021 12:13:03 +0000
Message-ID: <131880.c889065881@nixpkgs.nixlore.dev>
In-Reply-To: <131880@nixpkgs.nixlore.dev>
References: <131880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131880#issuecomment-889065881
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131880` at 90b8e6fa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages failed to build:

- python38Packages.aplpy <https://gist.github.com/5eb57faed5c4dbfb9fa116439dca6886>
- python38Packages.asdf <https://gist.github.com/575c37c48e9de651cad43224e9bbb423>
- python38Packages.dask-jobqueue <https://gist.github.com/3486b178d4369500cc40a83956b9dbc5>
- python38Packages.dask-xgboost <https://gist.github.com/647b095fcab0c6c8b464d80e04b98daf>
- python38Packages.pyregion <https://gist.github.com/de8beac78a13ac986651a741b4c29e72>
- python38Packages.pytest-astropy <https://gist.github.com/12632406e82daff94c089b97c6516b07>
- python38Packages.reproject <https://gist.github.com/17d3c7024bd878f6be43d5c9f16e229e>
- python38Packages.sunpy <https://gist.github.com/b5355dc5544338b67757242810cf5a15>
- python38Packages.tokenizers <https://gist.github.com/eeba49c212d816a521271b7207a221d2>
- python38Packages.transformers <https://gist.github.com/e4ed56eeba7500fa047fc0d7649eb37f>
- python39Packages.aplpy <https://gist.github.com/72ff050c8c4f75a629eeba8e99d2457f>
- python39Packages.asdf <https://gist.github.com/6b8c9bd304bd85db31ef02e20e6205c2>
- python39Packages.dask-jobqueue <https://gist.github.com/3690e75226504e1dde88283c8c4aa9b5>
- python39Packages.dask-xgboost <https://gist.github.com/ec5247d04b5d6c79b858f30b17807084>
- python39Packages.pyregion <https://gist.github.com/b13b2791c5eddb6416f4368d7dafbfea>
- python39Packages.pytest-astropy <https://gist.github.com/88cfb38bccdb18f15d8642dce8e24437>
- python39Packages.reproject <https://gist.github.com/bebc8a0bc3fc08b6adfc867c2b68d7a3>
- python39Packages.sunpy <https://gist.github.com/6b28a74d5e4c7cb4e524ea194d8b7c45>
- python39Packages.tokenizers <https://gist.github.com/98809c95c73b2966404867956ae51262>
- python39Packages.transformers <https://gist.github.com/bd90a3c86b2385e7401f13fd136f6924>

  24 packages skipped due to time constraints:

- python38Packages.caffe
- python38Packages.clifford
- python38Packages.dask-glm
- python38Packages.dask-ml
- python38Packages.datashader
- python38Packages.imgaug
- python38Packages.mask-rcnn
- python38Packages.rl-coach
- python38Packages.spacy-transformers
- python38Packages.spectral-cube
- ...

  48 packages built successfully:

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
- python38Packages.intake
- python38Packages.pims
- python38Packages.pyfftw
- python38Packages.pytest-astropy-header
- python38Packages.s3fs
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.smbprotocol
- python38Packages.sparse
- python38Packages.stytra
- python38Packages.tensorly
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
- python39Packages.intake
- python39Packages.pims
- python39Packages.pyfftw
- python39Packages.pytest-astropy-header
- python39Packages.s3fs
- python39Packages.scikitimage
- python39Packages.slicedimage
- python39Packages.smbprotocol
- python39Packages.sparse
- python39Packages.stytra
- python39Packages.tensorly

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131880` at 90b8e6fa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

- python38Packages.aplpy <https://gist.github.com/4327bd9ab638ebee515f2633260af8ea>
- python38Packages.asdf <https://gist.github.com/00a5073a638afa7433981923b0aa2dfd>
- python38Packages.batchgenerators <https://gist.github.com/417facb0f6db8f159a0ba145c2a63804>
- python38Packages.dask <https://gist.github.com/225beaee13c8f3fd453774a4cc4bc1d1>
- python38Packages.dask-image <https://gist.github.com/80ce168aa97e424775250b231a82b758>
- python38Packages.glymur <https://gist.github.com/9ca419f80521db31a4b2bfd5544c07e7>
- python38Packages.image-match <https://gist.github.com/06bcf4d4d2bb8ddc6c454caecdee1ee3>
- python38Packages.imagecorruptions <https://gist.github.com/db311c4c55f54e874921d6e2a33c141d>
- python38Packages.imgaug <https://gist.github.com/594aeb3a09f5068d1eb44c91df576b88>
- python38Packages.pims <https://gist.github.com/4b19bba810b9e3245160cc60a5f2fffe>
- python38Packages.pyfftw <https://gist.github.com/4ac3dfa26da3e45fe120c667b0e97d72>
- python38Packages.pyregion <https://gist.github.com/f463622f30c29219a06ca2f9dd04852b>
- python38Packages.pytest-astropy <https://gist.github.com/ea6a42d8171632e3859a53f76bfcc3f7>
- python38Packages.pytest-astropy-header <https://gist.github.com/de292e5c2d9fdb9e335177285a899a81>
- python38Packages.reproject <https://gist.github.com/3db08b20e9b9772d190f12ff60ebec72>
- python38Packages.scikitimage <https://gist.github.com/acc476ca959c4a28e4871248ce9fbf04>
- python38Packages.slicedimage <https://gist.github.com/f3bf8c3342b1aaecad72ee1051660108>
- python38Packages.sparse <https://gist.github.com/35e1f1c1e5d3745f9d5549ede8d463e6>
- python38Packages.stytra <https://gist.github.com/5495650c8e260bc4854cadeacab45f3f>
- python38Packages.tensorly <https://gist.github.com/cf43ae0b5e1de97aec78fc2fac99dfdd>
- python38Packages.tokenizers <https://gist.github.com/6ad28f7bfe3e113c1ebdb68c1546963d>
- python38Packages.transformers <https://gist.github.com/091d9c1153b23c053b55136808dc28b3>
- python39Packages.aplpy <https://gist.github.com/16ed6b546bfa58f49575ea7b1e8cdecd>
- python39Packages.asdf <https://gist.github.com/ce386bc40ccb1778ab1d6efcbe2751d5>
- python39Packages.batchgenerators <https://gist.github.com/066e1e54bb8368fa524f7d474212d475>
- python39Packages.dask <https://gist.github.com/d25de25ac0156287ba6187f3864fad62>
- python39Packages.dask-image <https://gist.github.com/c9e856732b7be2ba57bb9d57c91d8570>
- python39Packages.glymur <https://gist.github.com/9acfaef6bc021ccc7e46b9f539cedc04>
- python39Packages.image-match <https://gist.github.com/83ba1292983c020e24bc4bef703e27b2>
- python39Packages.imagecorruptions <https://gist.github.com/b9544ffaa46e13e74b51993ca13c9e41>
- python39Packages.imgaug <https://gist.github.com/a99af2f9b5cb1e380b560b2a4f114bfd>
- python39Packages.intake <https://gist.github.com/caece67bb7e3ad191a8c9ee14fc7386a>
- python39Packages.pims <https://gist.github.com/08ba8094655cb0911afb0718fdb3512d>
- python39Packages.pyfftw <https://gist.github.com/bfe5920c207fe9469f9f9adf75a3d848>
- python39Packages.pyregion <https://gist.github.com/10157382712e89146cca7f6f1c2df1bc>
- python39Packages.pytest-astropy <https://gist.github.com/82bceec9d20026ad2fbc3afa0c37ebe3>
- python39Packages.pytest-astropy-header <https://gist.github.com/b6796cbd4887ef60c3d5c8bd9e149a21>
- python39Packages.reproject <https://gist.github.com/96a231ee48f8115edfe52410e9acbc70>
- python39Packages.scikitimage <https://gist.github.com/8f0714dc98ef3d9d8cc491e5a9a66216>
- python39Packages.slicedimage <https://gist.github.com/1a5e6c0e05734c34b54eed910287dab0>
- python39Packages.sparse <https://gist.github.com/100e3892a259a544ed67be1a9f4ba3cf>
- python39Packages.stytra <https://gist.github.com/a25e1159c6e683723ea5f165b26ae07e>
- python39Packages.tensorly <https://gist.github.com/0029b3f8e9746b59f4448d60bb237fad>
- python39Packages.tokenizers <https://gist.github.com/ef9c9aa001a1a2efba68e65f4fddcf6d>
- python39Packages.transformers <https://gist.github.com/306098524813c765acfb39deecc68ada>

  13 packages skipped due to time constraints:

- python38Packages.clifford
- python38Packages.dask-glm
- python38Packages.intake
- python38Packages.mask-rcnn
- python38Packages.rl-coach
- python38Packages.spectral-cube
- python38Packages.sunpy
- python39Packages.clifford
- python39Packages.dask-glm
- python39Packages.mask-rcnn
- ...

  12 packages built successfully:

- python38Packages.datasets
- python38Packages.fastparquet
- python38Packages.fsspec
- python38Packages.gcsfs
- python38Packages.s3fs
- python38Packages.smbprotocol
- python39Packages.datasets
- python39Packages.fastparquet
- python39Packages.fsspec
- python39Packages.gcsfs
- python39Packages.s3fs
- python39Packages.smbprotocol

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
