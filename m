From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.httpcore: 0.12.3 -> 0.13.0
Date: Wed, 05 May 2021 18:24:56 +0000
Message-ID: <120119.c832910598@nixpkgs.nixlore.dev>
In-Reply-To: <120119@nixpkgs.nixlore.dev>
References: <120119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120119#issuecomment-832910598
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebasing on top of latest master and checking out the breakage. I need this change for home-assistant v2021.5.0.

- the astropy related package are going to be fixed in #120874
- fastapi is just broken
- sanic-testing pins `httpcore==0.12.*`
- PyRMVTransport doesn't work with `pytest-httpx==0.12.0` due to the above mentioned issue

to be continued.

Result of `nixpkgs-review pr 120119` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- python38Packages.clifford
- python38Packages.dask-jobqueue
- python38Packages.dask-xgboost
- python38Packages.pytest-sanic
- python38Packages.rl-coach
- python39Packages.dask-jobqueue
- python39Packages.dask-xgboost
- python39Packages.pytest-sanic
- python39Packages.rl-coach

  64 packages failed to build:

- dyndnsc
- home-assistant
- nixops
- python38Packages.PyRMVtransport
- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.authcaptureproxy
- python38Packages.dask-image
- python38Packages.datashader
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.fastapi
- python38Packages.imgaug
- python38Packages.intake
- python38Packages.json-logging
- python38Packages.mask-rcnn
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.radio_beam
- python38Packages.reproject
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.sanic-testing
- python38Packages.spectral-cube
- python38Packages.starlette
- python38Packages.sunpy
- python38Packages.teslajsonpy
- python39Packages.PyRMVtransport
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.batchgenerators
- python39Packages.caffe
- python39Packages.dask
- python39Packages.dask-gateway
- python39Packages.dask-glm
- python39Packages.dask-image
- python39Packages.dask-mpi
- python39Packages.distributed
- python39Packages.entrance
- python39Packages.entrance-with-router-features
- python39Packages.fastapi
- python39Packages.glymur
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.imgaug
- python39Packages.intake
- python39Packages.json-logging
- python39Packages.mask-rcnn
- python39Packages.pims
- python39Packages.pyfftw
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.radio_beam
- python39Packages.reproject
- python39Packages.sanic
- python39Packages.sanic-auth
- python39Packages.sanic-testing
- python39Packages.scikitimage
- python39Packages.slicedimage
- python39Packages.spectral-cube
- python39Packages.starlette
- python39Packages.streamz
- python39Packages.sunpy

  121 packages built:

- azure-cli
- buku
- datasette (python38Packages.datasette)
- flexget
- http-prompt
- httpie
- lexicon
- nvchecker (python38Packages.nvchecker)
- papis (python38Packages.papis)
- python38Packages.WSME
- python38Packages.aiobotocore
- python38Packages.aniso8601
- python38Packages.axis
- python38Packages.batchgenerators
- python38Packages.caffe
- python38Packages.dask
- python38Packages.dask-gateway
- python38Packages.dask-glm
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.datadog
- python38Packages.datasets
- python38Packages.deezer-python
- python38Packages.distributed
- python38Packages.duecredit
- python38Packages.elmax
- python38Packages.flask-limiter
- python38Packages.flask-restful
- python38Packages.flask-restplus
- python38Packages.flask-restx
- python38Packages.fsspec
- python38Packages.gcsfs
- python38Packages.glymur
- python38Packages.gradient
- python38Packages.gradient_statsd
- python38Packages.graphene
- python38Packages.habanero
- python38Packages.httpbin
- python38Packages.httpcore
- python38Packages.httpx
- python38Packages.ihatemoney
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.ipfshttpclient
- python38Packages.johnnycanencrypt
- python38Packages.knack
- python38Packages.pims
- python38Packages.pubnub
- python38Packages.pubnubsub-handler
- python38Packages.pyfftw
- python38Packages.pylitterbot
- python38Packages.pytenable
- python38Packages.pytest-astropy-header
- python38Packages.pytest-httpbin
- python38Packages.pytest-httpx
- python38Packages.pytest-vcr
- python38Packages.python-awair
- python38Packages.pywemo
- python38Packages.qiskit
- python38Packages.qiskit-ibmq-provider
- python38Packages.respx
- python38Packages.restfly
- python38Packages.s3fs
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.sparse
- python38Packages.streamz
- python38Packages.stumpy
- python38Packages.stytra
- python38Packages.tensorly
- python38Packages.tumpa
- python38Packages.vcrpy
- python38Packages.yalexs
- python39Packages.aiobotocore
- python39Packages.aniso8601
- python39Packages.authcaptureproxy
- python39Packages.axis
- python39Packages.datadog
- python39Packages.datasets
- python39Packages.datasette
- python39Packages.deezer-python
- python39Packages.duecredit
- python39Packages.elmax
- python39Packages.flask-limiter
- python39Packages.flask-restful
- python39Packages.flask-restplus
- python39Packages.flask-restx
- python39Packages.fsspec
- python39Packages.gcsfs
- python39Packages.gradient
- python39Packages.gradient_statsd
- python39Packages.graphene
- python39Packages.habanero
- python39Packages.httpbin
- python39Packages.httpcore
- python39Packages.httpx
- python39Packages.ihatemoney
- python39Packages.ipfshttpclient
- python39Packages.johnnycanencrypt
- python39Packages.knack
- python39Packages.nvchecker
- python39Packages.papis
- python39Packages.pubnub
- python39Packages.pubnubsub-handler
- python39Packages.pylitterbot
- python39Packages.pytenable
- python39Packages.pytest-httpbin
- python39Packages.pytest-httpx
- python39Packages.pytest-vcr
- python39Packages.python-awair
- python39Packages.pywemo
- python39Packages.qiskit
- python39Packages.qiskit-ibmq-provider
- python39Packages.respx
- python39Packages.restfly
- python39Packages.s3fs
- python39Packages.teslajsonpy
- python39Packages.tumpa
- python39Packages.vcrpy
- python39Packages.yalexs
- spotdl
