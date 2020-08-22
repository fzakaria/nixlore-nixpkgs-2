From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tensorflow: update to 2.3.0
Date: Sat, 22 Aug 2020 02:44:05 +0000
Message-ID: <95824.r472891270@nixpkgs.nixlore.dev>
In-Reply-To: <95824@nixpkgs.nixlore.dev>
References: <95824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95824#pullrequestreview-472891270
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lots of noise, don't know what's a regression

```
https://github.com/NixOS/nixpkgs/pull/95824
40 packages failed to build:
poretools python27Packages.Keras python27Packages.annoy python27Packages.awkward python27Packages.h5py python27Packages.h5py-mpi python27Packages.keras-applications python27Packages.phonopy python27Packages.tensorflow-bin python27Packages.tensorflow-bin_2 python27Packages.uproot python27Packages.uproot-methods python27Packages.worldengine python37Packages.arviz python37Packages.baselines python37Packages.clifford python37Packages.dm-sonnet python37Packages.edward python37Packages.graph_nets python37Packages.mask-rcnn python37Packages.optuna python37Packages.phonopy python37Packages.pymc3 python37Packages.qasm2image python37Packages.qiskit python37Packages.qiskit-aqua python37Packages.rl-coach python37Packages.sumo python37Packages.tensorflow python37Packages.tensorflow-bin python37Packages.tensorflow-bin_2 python37Packages.tensorflow-probability python37Packages.tensorflowWithCuda python37Packages.tflearn python38Packages.clifford python38Packages.phonopy python38Packages.qasm2image python38Packages.qiskit python38Packages.qiskit-aqua python38Packages.sumo

51 packages built:
python27Packages.tensorflow-estimator_2 python37Packages.Keras python37Packages.annoy python37Packages.awkward python37Packages.bayespy python37Packages.caffe python37Packages.dcmstack python37Packages.dicom2nifti python37Packages.dipy python37Packages.h5netcdf python37Packages.h5py python37Packages.h5py-mpi python37Packages.heudiconv python37Packages.hickle python37Packages.keras-applications python37Packages.nibabel python37Packages.nilearn python37Packages.nipy python37Packages.nipype python37Packages.nitime python37Packages.pybids python37Packages.pywick python37Packages.tensorflow_2 python37Packages.tensorflow-estimator_2 python37Packages.uproot python37Packages.uproot-methods python37Packages.worldengine python38Packages.Keras python38Packages.annoy python38Packages.awkward python38Packages.bayespy python38Packages.caffe python38Packages.dicom2nifti python38Packages.dipy python38Packages.h5netcdf python38Packages.h5py python38Packages.h5py-mpi python38Packages.hickle python38Packages.keras-applications python38Packages.nibabel python38Packages.nilearn python38Packages.nipy python38Packages.nipype python38Packages.pybids python38Packages.pywick python38Packages.tensorflow_2 python38Packages.tensorflow-estimator_2 python38Packages.uproot python38Packages.uproot-methods worldengine-cli visidata
```
