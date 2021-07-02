From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dill: 0.3.1.1 -> 0.3.4
Date: Fri, 02 Jul 2021 23:48:06 +0000
Message-ID: <129023.c873306695@nixpkgs.nixlore.dev>
In-Reply-To: <129023@nixpkgs.nixlore.dev>
References: <129023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129023#issuecomment-873306695
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129023` at 29b283b8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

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
- python38Packages.tensorflowWithCuda
- python39Packages.caffe
- python39Packages.dask-gateway
- python39Packages.dask-jobqueue
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.streamz
- python39Packages.tensorflowWithCuda

  59 packages failed to build:

- python38Packages.aplpy <https://gist.github.com/b295ec76b9167f4cf8af5c4c3c867ff4>
- python38Packages.asdf <https://gist.github.com/877011d7491b6fda161135de852cf1b1>
- python38Packages.batchgenerators <https://gist.github.com/fa942494402b5295ec70a40d66c869a6>
- python38Packages.celery <https://gist.github.com/e47eb8968738d523ad80332ddfbb99f6>
- python38Packages.dask <https://gist.github.com/d3440e501ff2bb88204938509575e4f5>
- python38Packages.dask-image <https://gist.github.com/4f3acc898813581533cacefd4ca11e8a>
- python38Packages.django-raster <https://gist.github.com/86a89e2794e219cfbe574b11149a0bb0>
- python38Packages.djmail <https://gist.github.com/0fbe53cb1767bc39cc7ac6f1d0ced6d2>
- python38Packages.flower <https://gist.github.com/9b2c34e64644688493d00bf8a8f8726d>
- python38Packages.glymur <https://gist.github.com/fdcee419b5489adb0384ff64ca473ab3>
- python38Packages.hickle <https://gist.github.com/2bc33190454e0fddefa3e7d3316318b9>
- python38Packages.image-match <https://gist.github.com/9f25981a7e5e9aba1f625e1091f6f140>
- python38Packages.imagecorruptions <https://gist.github.com/fa50b9b7c71d31136bcbddfc8937b329>
- python38Packages.pims <https://gist.github.com/cf5c5499e32827f620a999db4d8bd0b0>
- python38Packages.pyfftw <https://gist.github.com/0eb69b83cff5c5c8c55f95973203d939>
- python38Packages.pyregion <https://gist.github.com/116bffa6dea1acc8ec189a994170a528>
- python38Packages.pytest-astropy <https://gist.github.com/0b74325f611cdf07d0d105d018382df0>
- python38Packages.pytest-astropy-header <https://gist.github.com/3433bc964455db27fd76031dd78920f6>
- python38Packages.qiskit-terra <https://gist.github.com/1b90242485166cb9f85b06e0780790e1>
- python38Packages.reproject <https://gist.github.com/07e31712e88bfdb5e4ec18dd8334b562>
- python38Packages.scikitimage <https://gist.github.com/6764400e390e23f3c969016efa2c76f7>
- python38Packages.slicedimage <https://gist.github.com/9a5b3effa1ab0378ecefa338ce510028>
- python38Packages.sparse <https://gist.github.com/e872163e20ba4596cf7a9eee0e1b6a83>
- python38Packages.stytra <https://gist.github.com/75b3dad279f6248b70d87624bd4402db>
- python38Packages.tensorly <https://gist.github.com/b6e5ee3aee1ce81874e100b7dc17f74c>
- python39Packages.aplpy <https://gist.github.com/c61e6836b19f07ffd88e970a857f556c>
- python39Packages.asdf <https://gist.github.com/ba1d943684afa9191efd4a615b572ab0>
- python39Packages.batchgenerators <https://gist.github.com/6856670d6f6cd780172eecd2e27723b1>
- python39Packages.celery <https://gist.github.com/b3663932a4e15fcbe1cbcaaf6f15d661>
- python39Packages.dask <https://gist.github.com/0d5b03eee02da07fb49249f808637bca>
- python39Packages.dask-image <https://gist.github.com/ad0456c4c3f74e1d870ea42a94cc18fb>
- python39Packages.django-raster <https://gist.github.com/b24ea1b22cd5e81ec836538d62df9593>
- python39Packages.djmail <https://gist.github.com/265eaa170106527c825fbd41590b581f>
- python39Packages.flower <https://gist.github.com/64e76ea7a67db896c8264eab7e1e653c>
- python39Packages.glymur <https://gist.github.com/438dcf1285cd477c25abe6f2d4aff02c>
- python39Packages.hickle <https://gist.github.com/1cb8a2110c87eeaa31f7d3ea2db31894>
- python39Packages.image-match <https://gist.github.com/b656f83dac2ee97c2693cafac9d46f61>
- python39Packages.imagecorruptions <https://gist.github.com/53e79b0c3f768977f5842c629ef16952>
- python39Packages.pims <https://gist.github.com/37326b8d88707b1c256d522961e79bb3>
- python39Packages.pyfftw <https://gist.github.com/6d733830af374f66f16f8ea7277ea1bf>
- python39Packages.pyregion <https://gist.github.com/2b204011e5ac138325639b29a3630822>
- python39Packages.pytest-astropy <https://gist.github.com/69d74eae98799abad0af4f9a968eba22>
- python39Packages.pytest-astropy-header <https://gist.github.com/38cd6e38cad506b3a6931b92fa77728d>
- python39Packages.qiskit-terra <https://gist.github.com/7e162f6d96ccdf67f86a716de9d39426>
- python39Packages.reproject <https://gist.github.com/a1e386e7a5b38d729eb1b2a4a3aaea0e>
- python39Packages.scikitimage <https://gist.github.com/5e74dc2ad191ba749f163d381356125a>
- python39Packages.slicedimage <https://gist.github.com/de7f241bb9379c5ee82cfbfac418c871>
- python39Packages.sunpy <https://gist.github.com/c1d2d63a558a9ea46fd4ed9802cade9a>
- sourcehut.buildsrht <https://gist.github.com/fc48067db1d30d4297ef80cc84e1f413>
- sourcehut.coresrht <https://gist.github.com/f2415016fd6ac103c61c5fb04ce9c367>
- sourcehut.dispatchsrht <https://gist.github.com/88a004b61a8c9f1aa783f38692679562>
- sourcehut.gitsrht <https://gist.github.com/2e1ec03978f474f2435d758a8704fc2b>
- sourcehut.hgsrht <https://gist.github.com/90f9cc984fa67b47cb7a4b5dbd42a20e>
- sourcehut.hubsrht <https://gist.github.com/5602571a28a76a1b36650e5b9f55dc8f>
- sourcehut.listssrht <https://gist.github.com/f37bba3f3b523ad5b0b6ee8ab6aca332>
- sourcehut.mansrht <https://gist.github.com/a6ecb4c95723217878a528de7ef05478>
- sourcehut.metasrht <https://gist.github.com/1514782a0cee340ee36c54b7ce798840>
- sourcehut.pastesrht <https://gist.github.com/41fbb19f82e1755509c8ce55df97c1f9>
- sourcehut.todosrht <https://gist.github.com/98cd312f6334859d73a43d6b87c743e9>

  50 packages skipped due to time constraints:

- apache-airflow
- python38Packages.arviz
- python38Packages.baselines
- python38Packages.clifford
- python38Packages.dask-glm
- python38Packages.dm-sonnet
- python38Packages.edward
- python38Packages.graph_nets
- python38Packages.imgaug
- python38Packages.intake
- ...

  23 packages built successfully:

- git-annex-remote-googledrive
- python38Packages.Pyro4
- python38Packages.datasets
- python38Packages.dill
- python38Packages.drivelib
- python38Packages.expiringdict
- python38Packages.kombu
- python38Packages.multiprocess
- python38Packages.pathos
- python38Packages.sagemaker
- python38Packages.tokenizers
- python38Packages.transformers
- python39Packages.Pyro4
- python39Packages.datasets
- python39Packages.dill
- python39Packages.drivelib
- python39Packages.expiringdict
- python39Packages.kombu
- python39Packages.multiprocess
- python39Packages.pathos
- python39Packages.sagemaker
- python39Packages.tokenizers
- python39Packages.transformers

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/dill/default.nix:43:5:
```
   |
43 |     maintainers = with maintainers; [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129023` at 29b283b8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages failed to build:

- python38Packages.celery <https://gist.github.com/bf42774e69cdf05ef455255188c6b7dd>
- python38Packages.dask-xgboost <https://gist.github.com/132bfa4de8d5b6acca22f905ed199363>
- python38Packages.django-raster <https://gist.github.com/3473f6b8bc717c3955a8c4eab48c61f8>
- python38Packages.djmail <https://gist.github.com/cfe75cb8811f9486928f4c6f578a0593>
- python38Packages.flower <https://gist.github.com/8a3f8d83c9d63dbb38b407997fdfec65>
- python38Packages.hickle <https://gist.github.com/fe4a5c292c47e9ba94e284beea92a71f>
- python38Packages.pywick <https://gist.github.com/4af7cd5b636fd92f399a3a35244a5bfc>
- python39Packages.celery <https://gist.github.com/d86e65ffff01da82d4d48ebfc8a743bd>
- python39Packages.dask-xgboost <https://gist.github.com/5bcc0e9fdd7d02ffc3dd48b64ed8cb2f>
- python39Packages.django-raster <https://gist.github.com/29515d955d65c304741a0fb6dff9cf15>
- python39Packages.djmail <https://gist.github.com/e8ee6ce68dcc1d358c593c8ef6542c80>
- python39Packages.flower <https://gist.github.com/02b25963dda77cbcf2463e5039c25372>
- python39Packages.hickle <https://gist.github.com/199e8ac6ec472697845887126a1658b6>
- python39Packages.pywick <https://gist.github.com/16612485f98d45bee16da369e6e04c39>
- sourcehut.buildsrht <https://gist.github.com/08c459319581fb73957e16a9bd404b03>
- sourcehut.coresrht <https://gist.github.com/258ec5aef9c2e2213bfdaed205857e33>
- sourcehut.dispatchsrht <https://gist.github.com/825704ea7c55394cd55d630fd3333831>
- sourcehut.hgsrht <https://gist.github.com/d9d28889ba83df964e37f49070b5e16a>
- sourcehut.hubsrht <https://gist.github.com/a06602a30aa35fa7a492f92d39d2af7d>
- sourcehut.listssrht <https://gist.github.com/0abb4e7b2804cc594f0bceecce3db09b>
- sourcehut.mansrht <https://gist.github.com/0f732fd500fe6d6c4f7b74d48e28e22d>
- sourcehut.metasrht <https://gist.github.com/a54031d538e992e9a57edd81fdc8977e>
- sourcehut.pastesrht <https://gist.github.com/87551d52c3f98b9098e975f2bf66e6bd>
- sourcehut.todosrht <https://gist.github.com/bb818171e364bc121a2dab07292123b8>

  61 packages skipped due to time constraints:

- apache-airflow
- gpt2tc
- python38Packages.arviz
- python38Packages.baselines
- python38Packages.caffe
- python38Packages.clifford
- python38Packages.dask-glm
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.datashader
- ...

  68 packages built successfully:

- git-annex-remote-googledrive
- python38Packages.Pyro4
- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.batchgenerators
- python38Packages.dask
- python38Packages.dask-gateway
- python38Packages.dask-image
- python38Packages.dask-mpi
- python38Packages.datasets
- python38Packages.dill
- python38Packages.distributed
- python38Packages.drivelib
- python38Packages.expiringdict
- python38Packages.glymur
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.kombu
- python38Packages.multiprocess
- python38Packages.pathos
- python38Packages.pims
- python38Packages.pyfftw
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.qiskit-terra
- python38Packages.reproject
- python38Packages.rising
- python38Packages.sagemaker
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.sparse
- python38Packages.stytra
- python38Packages.tensorly
- python38Packages.tokenizers
- python38Packages.transformers
- python39Packages.Pyro4
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.dask
- python39Packages.dask-gateway
- python39Packages.dask-image
- python39Packages.dask-mpi
- python39Packages.datasets
- python39Packages.dill
- python39Packages.distributed
- python39Packages.drivelib
- python39Packages.expiringdict
- python39Packages.glymur
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.kombu
- python39Packages.multiprocess
- python39Packages.pathos
- python39Packages.pims
- python39Packages.pyfftw
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.qiskit-terra
- python39Packages.reproject
- python39Packages.rising
- python39Packages.sagemaker
- python39Packages.scikitimage
- python39Packages.slicedimage
- python39Packages.sunpy
- python39Packages.tokenizers
- python39Packages.transformers

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/dill/default.nix:43:5:
```
   |
43 |     maintainers = with maintainers; [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
