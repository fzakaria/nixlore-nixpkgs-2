From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Assorted python updates related to python310
Date: Mon, 31 Jan 2022 19:28:13 +0000
Message-ID: <154197.c1026130147@nixpkgs.nixlore.dev>
In-Reply-To: <154197@nixpkgs.nixlore.dev>
References: <154197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154197#issuecomment-1026130147
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python310Package.mpi4py` doesn't build on master, but does now build on this branch.

A lot of other packages seems to be broken though.

Result of `nixpkgs-review pr 154197` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  26 packages marked as broken and skipped:

- python310Packages.dask-xgboost
- python310Packages.dm-haiku
- python310Packages.dm-sonnet
- python310Packages.einops
- python310Packages.flax
- python310Packages.graph_nets
- python310Packages.hickle
- python310Packages.nipype
- python310Packages.optax
- python310Packages.optuna
- python310Packages.pybids
- python310Packages.pywick
- python310Packages.rl-coach
- python310Packages.spacy-transformers
- python310Packages.test-tube
- python310Packages.treex
- python39Packages.dask-xgboost
- python39Packages.dm-sonnet
- python39Packages.graph_nets
- python39Packages.hickle
- python39Packages.nipype
- python39Packages.optuna
- python39Packages.pybids
- python39Packages.pymc3
- python39Packages.pywick
- python39Packages.rl-coach

  154 packages failed to build:

- diffoscope
- gpt2tc
- intensity-normalization (python39Packages.intensity-normalization)
- napari (python39Packages.napari)
- paraview
- python310Packages.annoy
- python310Packages.aplpy
- python310Packages.asdf
- python310Packages.batchgenerators
- python310Packages.bayespy
- python310Packages.caffe
- python310Packages.catalogue
- python310Packages.dask-gateway
- python310Packages.dask-image
- python310Packages.dask-jobqueue
- python310Packages.dask-mpi
- python310Packages.dicom2nifti
- python310Packages.dipy
- python310Packages.distributed
- python310Packages.env-canada
- python310Packages.fenics
- python310Packages.fipy
- python310Packages.h5netcdf
- python310Packages.h5py
- python310Packages.h5py-mpi
- python310Packages.handout
- python310Packages.hoomd-blue
- python310Packages.image-match
- python310Packages.imagecodecs-lite
- python310Packages.imagecorruptions
- python310Packages.imageio
- python310Packages.imgaug
- python310Packages.intensity-normalization
- python310Packages.keras
- python310Packages.keras-applications
- python310Packages.meshio
- python310Packages.moviepy
- python310Packages.mpi4py
- python310Packages.napari
- python310Packages.napari-console
- python310Packages.napari-svg
- python310Packages.nibabel
- python310Packages.nilearn
- python310Packages.nipy
- python310Packages.nitime
- python310Packages.nitransforms
- python310Packages.phonopy
- python310Packages.pims
- python310Packages.pyregion
- python310Packages.pytest-astropy
- python310Packages.pytest-astropy-header
- python310Packages.python-openems
- python310Packages.qiskit-aqua
- python310Packages.qiskit-nature
- python310Packages.reproject
- python310Packages.runway-python
- python310Packages.scikitimage
- python310Packages.sfepy
- python310Packages.slicedimage
- python310Packages.spacy
- python310Packages.spacy-pkuseg
- python310Packages.spectral-cube
- python310Packages.srsly
- python310Packages.streamz
- python310Packages.sumo
- python310Packages.sunpy
- python310Packages.textacy
- python310Packages.thinc
- python310Packages.tifffile
- python310Packages.worldengine
- python39Packages.annoy
- python39Packages.aplpy
- python39Packages.arviz
- python39Packages.asdf
- python39Packages.batchgenerators
- python39Packages.bayespy
- python39Packages.caffe
- python39Packages.catalogue
- python39Packages.clifford
- python39Packages.cppe
- python39Packages.dask-gateway
- python39Packages.dask-image
- python39Packages.dask-jobqueue
- python39Packages.dask-ml
- python39Packages.dask-mpi
- python39Packages.datashader
- python39Packages.dicom2nifti
- python39Packages.dipy
- python39Packages.distributed
- python39Packages.dm-haiku
- python39Packages.einops
- python39Packages.env-canada
- python39Packages.fenics
- python39Packages.fipy
- python39Packages.flax
- python39Packages.glymur
- python39Packages.h5netcdf
- python39Packages.h5py
- python39Packages.h5py-mpi
- python39Packages.handout
- python39Packages.hoomd-blue
- python39Packages.image-match
- python39Packages.imagecodecs-lite
- python39Packages.imagecorruptions
- python39Packages.imageio
- python39Packages.imgaug
- python39Packages.keras
- python39Packages.keras-applications
- python39Packages.meshio
- python39Packages.moviepy
- python39Packages.mpi4py
- python39Packages.napari-console
- python39Packages.napari-svg
- python39Packages.nibabel
- python39Packages.nilearn
- python39Packages.nipy
- python39Packages.nitime
- python39Packages.nitransforms
- python39Packages.optax
- python39Packages.phonopy
- python39Packages.pims
- python39Packages.pyregion
- python39Packages.pyscf
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.python-openems
- python39Packages.qiskit
- python39Packages.qiskit-aqua
- python39Packages.qiskit-nature
- python39Packages.reproject
- python39Packages.runway-python
- python39Packages.scikitimage
- python39Packages.sfepy
- python39Packages.slicedimage
- python39Packages.spacy
- python39Packages.spacy-pkuseg
- python39Packages.spacy-transformers
- python39Packages.spectral-cube
- python39Packages.srsly
- python39Packages.streamz
- python39Packages.stumpy
- python39Packages.stytra
- python39Packages.sumo
- python39Packages.sunpy
- python39Packages.test-tube
- python39Packages.textacy
- python39Packages.thinc
- python39Packages.tifffile
- python39Packages.treex
- worldengine-cli (python39Packages.worldengine)
- tartube
- tartube-yt-dlp
- veusz
- visidata

  1 package built:

- python310Packages.glymur
