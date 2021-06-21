From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dask: 2021.03.0 -> 2021.06.1
Date: Mon, 21 Jun 2021 18:28:22 +0000
Message-ID: <127601.c865252443@nixpkgs.nixlore.dev>
In-Reply-To: <127601@nixpkgs.nixlore.dev>
References: <127601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127601#issuecomment-865252443
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this PR I also commit fix to python-distributed and python-streamz. Now I'm having this results:

7 packages marked as broken and skipped:
python38Packages.clifford python38Packages.dask-jobqueue python38Packages.dask-xgboost python38Packages.rl-coach python39Packages.dask-jobqueue python39Packages.dask-xgboost python39Packages.rl-coach

5 packages failed to build:
python38Packages.datashader python38Packages.intake python38Packages.sunpy python39Packages.intake python39Packages.sunpy

55 packages built:
python38Packages.aplpy python38Packages.asdf python38Packages.batchgenerators python38Packages.caffe python38Packages.dask python38Packages.dask-gateway python38Packages.dask-glm python38Packages.dask-image python38Packages.dask-ml python38Packages.dask-mpi python38Packages.distributed python38Packages.glymur python38Packages.image-match python38Packages.imagecorruptions python38Packages.imgaug python38Packages.mask-rcnn python38Packages.pims python38Packages.pyfftw python38Packages.pyregion python38Packages.pytest-astropy python38Packages.pytest-astropy-header python38Packages.reproject python38Packages.scikitimage python38Packages.slicedimage python38Packages.sparse python38Packages.spectral-cube python38Packages.streamz python38Packages.stumpy python38Packages.stytra python38Packages.tensorly python39Packages.aplpy python39Packages.asdf python39Packages.batchgenerators python39Packages.caffe python39Packages.dask python39Packages.dask-gateway python39Packages.dask-glm python39Packages.dask-image python39Packages.dask-mpi python39Packages.distributed python39Packages.glymur python39Packages.image-match python39Packages.imagecorruptions python39Packages.imgaug python39Packages.mask-rcnn python39Packages.pims python39Packages.pyfftw python39Packages.pyregion python39Packages.pytest-astropy python39Packages.pytest-astropy-header python39Packages.reproject python39Packages.scikitimage python39Packages.slicedimage python39Packages.spectral-cube python39Packages.streamz
