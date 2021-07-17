From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymemcache: 3.4.4 -> 3.5.0
Date: Sat, 17 Jul 2021 09:13:06 +0000
Message-ID: <130431.c881863320@nixpkgs.nixlore.dev>
In-Reply-To: <130431@nixpkgs.nixlore.dev>
References: <130431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130431#issuecomment-881863320
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130431` at f791cbb4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- buku <https://gist.github.com/6dc0e332d44a99d47b6b72c94da18176>
- python38Packages.gradient <https://gist.github.com/a21dc85d35eb76246dc946c19de1a4b0>
- python38Packages.tokenizers <https://gist.github.com/73b9c7f73ce96471701fcbf6b26c1bc9>
- python38Packages.transformers <https://gist.github.com/d7678a79fcb76c9479676f7114cf93b0>
- python39Packages.gradient <https://gist.github.com/26c633f47a3a44e12d28a3cd029a70bd>
- python39Packages.tokenizers <https://gist.github.com/01a4e910853fa1525ecf6b3e9387d880>
- python39Packages.transformers <https://gist.github.com/d0a10b13d2d11a0991331e104649d630>

  39 packages skipped due to time constraints:

- home-assistant
- lexicon
- nixops
- python38Packages.batchgenerators
- python38Packages.caffe
- python38Packages.clifford
- python38Packages.dask-gateway
- python38Packages.dask-glm
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- ...

  103 packages built successfully:

- azure-cli
- haskellPackages.nvfetcher
- http-prompt
- httpie
- mastodon-archive
- nvchecker (python38Packages.nvchecker)
- nvfetcher
- papis (python38Packages.papis)
- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.dask
- python38Packages.dask-image
- python38Packages.datadog
- python38Packages.datasets
- python38Packages.deezer-python
- python38Packages.duecredit
- python38Packages.fastparquet
- python38Packages.flask-limiter
- python38Packages.fsspec
- python38Packages.gcsfs
- python38Packages.glymur
- python38Packages.gradient_statsd
- python38Packages.habanero
- python38Packages.hangups
- python38Packages.httpbin
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.johnnycanencrypt
- python38Packages.knack
- python38Packages.mastodon-py
- python38Packages.mechanicalsoup
- python38Packages.pims
- python38Packages.pubnub
- python38Packages.pubnubsub-handler
- python38Packages.pyfftw
- python38Packages.pymemcache
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.pytest-httpbin
- python38Packages.pytest-vcr
- python38Packages.python-awair
- python38Packages.pywemo
- python38Packages.qiskit
- python38Packages.qiskit-ibmq-provider
- python38Packages.reproject
- python38Packages.restfly
- python38Packages.s3fs
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.sparse
- python38Packages.stytra
- python38Packages.tensorly
- python38Packages.tumpa
- python38Packages.vcrpy
- python38Packages.yalexs
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.batchgenerators
- python39Packages.dask
- python39Packages.dask-image
- python39Packages.datadog
- python39Packages.datasets
- python39Packages.deezer-python
- python39Packages.duecredit
- python39Packages.flask-limiter
- python39Packages.fsspec
- python39Packages.gcsfs
- python39Packages.glymur
- python39Packages.gradient_statsd
- python39Packages.habanero
- python39Packages.hangups
- python39Packages.httpbin
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.johnnycanencrypt
- python39Packages.knack
- python39Packages.mastodon-py
- python39Packages.mechanicalsoup
- python39Packages.nvchecker
- python39Packages.papis
- python39Packages.pims
- python39Packages.pubnub
- python39Packages.pubnubsub-handler
- python39Packages.pyfftw
- python39Packages.pymemcache
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.pytest-httpbin
- python39Packages.pytest-vcr
- python39Packages.python-awair
- python39Packages.pywemo
- python39Packages.qiskit
- python39Packages.qiskit-ibmq-provider
- python39Packages.reproject
- python39Packages.restfly
- python39Packages.s3fs
- python39Packages.scikitimage
- python39Packages.slicedimage
- python39Packages.tumpa
- python39Packages.vcrpy
- python39Packages.yalexs

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130431` at f791cbb4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  44 packages failed to build:

- buku <https://gist.github.com/27e6aafac81528a56565893ad551a091>
- python38Packages.aplpy <https://gist.github.com/3746c1be0d95106fcb2616ec66ffcd87>
- python38Packages.asdf <https://gist.github.com/e04ce9c412f3e4197d2ca57668c4c327>
- python38Packages.batchgenerators <https://gist.github.com/0a43eb1a4ec26ab333ea73ba24f898a7>
- python38Packages.dask <https://gist.github.com/4b16c7d3c141cd9ad906de5020737dc7>
- python38Packages.dask-image <https://gist.github.com/dc0b82aa544d8288a87d682caa9ffaf0>
- python38Packages.glymur <https://gist.github.com/7f138539530da7ac6ec8b28c678da9bd>
- python38Packages.gradient <https://gist.github.com/4c06d9f8636279ab6f43af6d9a74e466>
- python38Packages.image-match <https://gist.github.com/2ad9bc266f415131ddeea4b1c7b5cafe>
- python38Packages.imagecorruptions <https://gist.github.com/5bf81206482c9f3fba048d9c09224d29>
- python38Packages.pims <https://gist.github.com/17cba16a6a62331862b19249bfe1d53e>
- python38Packages.pyfftw <https://gist.github.com/c5bed7072d40657b05b01392d7eab941>
- python38Packages.pyregion <https://gist.github.com/161156710ed00840bea37d58364aa8ae>
- python38Packages.pytest-astropy <https://gist.github.com/393e718d4feb3f815ff0ec136ce182e9>
- python38Packages.pytest-astropy-header <https://gist.github.com/9ff0c6e26f69455758fcd07ef4e0e280>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/b595e644c9b202b4f95ea2ed83c361ed>
- python38Packages.reproject <https://gist.github.com/df24670c7360cb550113c4abb525c551>
- python38Packages.scikitimage <https://gist.github.com/e50689ec1495b5b3c22772f585f8fbb8>
- python38Packages.slicedimage <https://gist.github.com/4ac6c8ed250e6e4e5a8894f6c71e690d>
- python38Packages.sparse <https://gist.github.com/0549e025abe9fc32d1fcb175b95d0e3d>
- python38Packages.stytra <https://gist.github.com/a1e30d206a93e94416798de5a2024ab3>
- python38Packages.tensorly <https://gist.github.com/09fe400a310327cf0e4b969b2e33588a>
- python38Packages.tokenizers <https://gist.github.com/1d85ece4b99e727ed3c46399c074c78f>
- python38Packages.transformers <https://gist.github.com/7772244d1c2fb9c6b8f0a9da6c12be1d>
- python39Packages.aplpy <https://gist.github.com/2d9b74afa0a006388bb06a9b71bf363d>
- python39Packages.asdf <https://gist.github.com/b38c82e8f8b2195fbb291383264936d8>
- python39Packages.batchgenerators <https://gist.github.com/6ba271a3a99fe5c847437080c5af43f5>
- python39Packages.dask <https://gist.github.com/5409f6279dbde484e4335d8686cba3da>
- python39Packages.dask-image <https://gist.github.com/e20fff2d111c0ba58cad564765d47ef7>
- python39Packages.glymur <https://gist.github.com/78f61bdd41fbd7e29decb5cc7cf98bbc>
- python39Packages.gradient <https://gist.github.com/0f6b3e355bfc85daba500497ce88c75e>
- python39Packages.image-match <https://gist.github.com/d2726be6b509464229a8b698637514f6>
- python39Packages.imagecorruptions <https://gist.github.com/9cdb22ac7faf5cb010dea64a3e4a1776>
- python39Packages.pims <https://gist.github.com/cd2b243a27ea0a81beb68144302f4abb>
- python39Packages.pyfftw <https://gist.github.com/f732f70839b04119d4ad20e7494c9870>
- python39Packages.pyregion <https://gist.github.com/41b7973d093fc0f2a7d1d4da2a4d0a2f>
- python39Packages.pytest-astropy <https://gist.github.com/ff49bddf1ba0cd0c7e712cfd009ea99e>
- python39Packages.pytest-astropy-header <https://gist.github.com/74053619ae76d6b044458364995cf594>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/f3455c3f85fa310bd3c6c85c5c24b389>
- python39Packages.reproject <https://gist.github.com/6ad8d16085b8d3acea7402ce85f96006>
- python39Packages.scikitimage <https://gist.github.com/de7208d5e4900659bb2084210e4cdcdb>
- python39Packages.slicedimage <https://gist.github.com/52a5bfcfec495ff4130f45125d9aad0d>
- python39Packages.tokenizers <https://gist.github.com/3fcfed87def87d06029ac6509a10fbed>
- python39Packages.transformers <https://gist.github.com/d3a82bc0f5df1e0bd57fb2883b0925e1>

  22 packages skipped due to time constraints:

- home-assistant
- lexicon
- papis (python38Packages.papis)
- python38Packages.clifford
- python38Packages.dask-glm
- python38Packages.imgaug
- python38Packages.intake
- python38Packages.mask-rcnn
- python38Packages.pytenable
- python38Packages.qiskit
- ...

  65 packages built successfully:

- azure-cli
- haskellPackages.nvfetcher
- http-prompt
- httpie
- mastodon-archive
- nixops
- nvchecker (python38Packages.nvchecker)
- nvfetcher
- python38Packages.datadog
- python38Packages.datasets
- python38Packages.deezer-python
- python38Packages.duecredit
- python38Packages.fastparquet
- python38Packages.flask-limiter
- python38Packages.fsspec
- python38Packages.gcsfs
- python38Packages.gradient_statsd
- python38Packages.habanero
- python38Packages.hangups
- python38Packages.httpbin
- python38Packages.johnnycanencrypt
- python38Packages.knack
- python38Packages.mastodon-py
- python38Packages.mechanicalsoup
- python38Packages.pubnub
- python38Packages.pubnubsub-handler
- python38Packages.pymemcache
- python38Packages.pytest-httpbin
- python38Packages.pytest-vcr
- python38Packages.python-awair
- python38Packages.pywemo
- python38Packages.restfly
- python38Packages.s3fs
- python38Packages.tumpa
- python38Packages.vcrpy
- python38Packages.yalexs
- python39Packages.datadog
- python39Packages.datasets
- python39Packages.deezer-python
- python39Packages.duecredit
- python39Packages.flask-limiter
- python39Packages.fsspec
- python39Packages.gcsfs
- python39Packages.gradient_statsd
- python39Packages.habanero
- python39Packages.hangups
- python39Packages.httpbin
- python39Packages.johnnycanencrypt
- python39Packages.knack
- python39Packages.mastodon-py
- python39Packages.mechanicalsoup
- python39Packages.nvchecker
- python39Packages.papis
- python39Packages.pubnub
- python39Packages.pubnubsub-handler
- python39Packages.pymemcache
- python39Packages.pytest-httpbin
- python39Packages.pytest-vcr
- python39Packages.python-awair
- python39Packages.pywemo
- python39Packages.restfly
- python39Packages.s3fs
- python39Packages.tumpa
- python39Packages.vcrpy
- python39Packages.yalexs

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
