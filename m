From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.h5py: 3.1.0 -> 3.2.1
Date: Fri, 09 Apr 2021 07:17:25 +0000
Message-ID: <118844.c816470207@nixpkgs.nixlore.dev>
In-Reply-To: <118844@nixpkgs.nixlore.dev>
References: <118844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118844#issuecomment-816470207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 118844` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

11 packages marked as broken and skipped:

- python38Packages.arviz
- python38Packages.clifford
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.rl-coach
- python39Packages.dm-sonnet
- python39Packages.graph_nets
- python39Packages.optuna
- python39Packages.rl-coach

  6 packages failed to build and already failed to build on hydra master:

- python38Packages.hickle: log was empty
- python38Packages.nilearn: log was empty
- python38Packages.pywick: log was empty
- python39Packages.hickle: log was empty
- python39Packages.nilearn: log was empty
- python39Packages.pywick: log was empty

  2 packages failed to build and are new build failures:

- python38Packages.qiskit: log was empty
- python38Packages.qiskit-aqua: log was empty

64 packages built:

- gpt2tc
- python38Packages.Keras
- python38Packages.annoy
- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.bayespy
- python38Packages.caffe
- python38Packages.dicom2nifti
- python38Packages.dipy
- python38Packages.h5netcdf
- python38Packages.h5py
- python38Packages.h5py-mpi
- python38Packages.keras-applications
- python38Packages.meshio
- python38Packages.nibabel
- python38Packages.nipy
- python38Packages.nipype
- python38Packages.nitime
- python38Packages.phonopy
- python38Packages.pybids
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.python-openems
- python38Packages.radio_beam
- python38Packages.reproject
- python38Packages.sfepy
- python38Packages.spectral-cube
- python38Packages.sumo
- python38Packages.sunpy
- python38Packages.worldengine
- python39Packages.Keras
- python39Packages.annoy
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.bayespy
- python39Packages.caffe
- python39Packages.dicom2nifti
- python39Packages.dipy
- python39Packages.h5netcdf
- python39Packages.h5py
- python39Packages.h5py-mpi
- python39Packages.keras-applications
- python39Packages.meshio
- python39Packages.nibabel
- python39Packages.nipy
- python39Packages.nipype
- python39Packages.nitime
- python39Packages.phonopy
- python39Packages.pybids
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.python-openems
- python39Packages.qiskit
- python39Packages.qiskit-aqua
- python39Packages.radio_beam
- python39Packages.reproject
- python39Packages.sfepy
- python39Packages.spectral-cube
- python39Packages.sumo
- python39Packages.sunpy
- python39Packages.worldengine
- visidata

----

python38Packages.qiskit has a separate PR fixing and updating all of the dependencies.
