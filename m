From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfabric: 1.11.0 -> 1.11.1
Date: Mon, 02 Nov 2020 17:48:49 +0000
Message-ID: <101671.r521863352@nixpkgs.nixlore.dev>
In-Reply-To: <101671@nixpkgs.nixlore.dev>
References: <101671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101671#pullrequestreview-521863352
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

failures broken on master
```
https://github.com/NixOS/nixpkgs/pull/101671
18 packages marked as broken and skipped:
python37Packages.arviz python37Packages.baselines python37Packages.cntk python37Packages.dm-sonnet python37Packages.edward python37Packages.graph_nets python37Packages.optuna python37Packages.pymc3 python37Packages.rl-coach python37Packages.tensorflow python37Packages.tensorflow-build python37Packages.tensorflow-build_1 python37Packages.tensorflow-probability python37Packages.tensorflowWithCuda python37Packages.tensorflowWithoutCuda python37Packages.tensorflow_1 python37Packages.tflearn python38Packages.cntk

5 packages failed to build:
cntk openmolcas python27Packages.cntk python37Packages.streamz python38Packages.streamz

64 packages built:
dl-poly-classic-mpi elmerfem freecad getdp globalarrays gromacsDoubleMpi gromacsMpi haskellPackages.haskell-mpi hdf5-mpi highfive-mpi hpcg hpl ior lammps-mpi libfabric migrate netcdf-mpi neuron-full neuron-mpi openmpi paraview parmetis precice python27Packages.fipy python27Packages.mpi4py python37Packages.dask-gateway python37Packages.dask-jobqueue python37Packages.dask-ml python37Packages.dask-mpi python37Packages.dask-xgboost python37Packages.datashader python37Packages.dftfit python37Packages.distributed python37Packages.fenics python37Packages.fipy python37Packages.h5py-mpi python37Packages.lammps-cython python37Packages.mask-rcnn python37Packages.mpi4py python37Packages.neuron-mpi python37Packages.stumpy python37Packages.tensorflow_2 python38Packages.dask-gateway python38Packages.dask-jobqueue python38Packages.dask-ml python38Packages.dask-mpi python38Packages.dask-xgboost python38Packages.datashader python38Packages.dftfit python38Packages.distributed python38Packages.fenics python38Packages.fipy python38Packages.h5py-mpi python38Packages.lammps-cython python38Packages.mask-rcnn python38Packages.mpi4py python38Packages.neuron-mpi python38Packages.stumpy python38Packages.tensorflow_2 quantum-espresso-mpi raxml-mpi scalapack scotch siesta-mpi
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
