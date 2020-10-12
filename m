From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [20.09] python3Packages.dask: limit processes on tests, fix downstream
Date: Mon, 12 Oct 2020 19:07:18 +0000
Message-ID: <100167.c707295942@nixpkgs.nixlore.dev>
In-Reply-To: <100167@nixpkgs.nixlore.dev>
References: <100167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100167#issuecomment-707295942
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No regressions: other packages are already failing on release-20.09. Overall improvement
```
https://github.com/NixOS/nixpkgs/pull/100167
4 packages marked as broken and skipped:
python37Packages.qasm2image python37Packages.rl-coach python37Packages.tensorflowWithCuda python38Packages.qasm2image

6 packages failed to build:
python37Packages.clifford python37Packages.graph_nets python37Packages.optuna python37Packages.pymc3 python37Packages.tensorflow-bin python37Packages.tensorflow-bin_2

75 packages built:
python27Packages.tensorflow-estimator_2 python37Packages.Keras python37Packages.annoy python37Packages.arviz python37Packages.awkward python37Packages.baselines python37Packages.bayespy python37Packages.caffe python37Packages.datashader python37Packages.dcmstack python37Packages.dicom2nifti python37Packages.dipy python37Packages.dm-sonnet python37Packages.edward python37Packages.h5netcdf python37Packages.h5py python37Packages.h5py-mpi python37Packages.heudiconv python37Packages.hickle python37Packages.intake python37Packages.keras-applications python37Packages.mask-rcnn python37Packages.nibabel python37Packages.nilearn python37Packages.nipy python37Packages.nipype python37Packages.nitime python37Packages.phonopy python37Packages.pybids python37Packages.pywick python37Packages.qiskit python37Packages.qiskit-aqua python37Packages.sumo python37Packages.tensorflow python37Packages.tensorflow_2 python37Packages.tensorflow-estimator_2 python37Packages.tensorflow-probability python37Packages.tensorly python37Packages.tflearn python37Packages.uproot python37Packages.uproot-methods python37Packages.worldengine python38Packages.Keras python38Packages.annoy python38Packages.awkward python38Packages.bayespy python38Packages.caffe python38Packages.clifford python38Packages.datashader python38Packages.dicom2nifti python38Packages.dipy python38Packages.h5netcdf python38Packages.h5py python38Packages.h5py-mpi python38Packages.hickle python38Packages.intake python38Packages.keras-applications python38Packages.mask-rcnn python38Packages.nibabel python38Packages.nilearn python38Packages.nipy python38Packages.nipype python38Packages.phonopy python38Packages.pybids python38Packages.pywick python38Packages.qiskit python38Packages.qiskit-aqua python38Packages.sumo python38Packages.tensorflow_2 python38Packages.tensorflow-estimator_2 python38Packages.tensorly python38Packages.uproot python38Packages.uproot-methods worldengine-cli visidata
```
