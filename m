From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rdma-core: 31.2 -> 33.0
Date: Fri, 01 Jan 2021 11:21:13 +0000
Message-ID: <108114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108114
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/linux-rdma/rdma-core/releases/tag/v33.0

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Result of `nixpkgs-review` [1](https://github.com/Mic92/nixpkgs-review)

  20 packages marked as broken and skipped:

- bareos
- python37Packages.arviz
- python37Packages.baselines
- python37Packages.cntk
- python37Packages.dm-sonnet
- python37Packages.edward
- python37Packages.graph_nets
- python37Packages.optuna
- python37Packages.pymc3
- python37Packages.pyslurm
- python37Packages.rl-coach
- python37Packages.tensorflow
- python37Packages.tensorflow-probability
- python37Packages.tensorflowWithCuda
- python37Packages.tensorflowWithoutCuda
- python37Packages.tflearn
- python38Packages.cntk
- python38Packages.pyslurm
- python39Packages.cntk
- python39Packages.pyslurm

  31 packages failed to build:

- cntk
- python37Packages.dask-gateway
- python37Packages.dask-jobqueue
- python37Packages.dask-ml
- python37Packages.dask-mpi
- python37Packages.dask-xgboost
- python37Packages.datashader
- python37Packages.dftfit
- python37Packages.distributed
- python37Packages.h5py-mpi
- python37Packages.lammps-cython
- python37Packages.mask-rcnn
- python37Packages.streamz
- python37Packages.stumpy
- python37Packages.tensorflow-build_2
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.dftfit
- python38Packages.distributed
- python38Packages.lammps-cython
- python38Packages.mask-rcnn
- python38Packages.streamz
- python38Packages.stumpy
- python38Packages.tensorflow-build_2
- python39Packages.tensorflow-build_2
- samba4Full
- tts

  49 packages built:

- ceph
- ceph-client
- dl-poly-classic-mpi
- elmerfem
- freecad
- getdp
- globalarrays
- gromacsDoubleMpi
- gromacsMpi
- hdf5-mpi
- highfive-mpi
- hpcg
- hpl
- rdma-core (infiniband-diags)
- ior
- lammps-mpi
- libceph
- migrate
- netcdf-mpi
- neuron-full
- neuron-mpi
- openmolcas
- openmpi
- opensm
- paraview
- parmetis
- precice
- python37Packages.fenics
- python37Packages.fipy
- python37Packages.mpi4py
- python37Packages.neuron-mpi
- python38Packages.fenics
- python38Packages.fipy
- python38Packages.h5py-mpi
- python38Packages.mpi4py
- python38Packages.neuron-mpi
- python39Packages.fenics
- python39Packages.fipy
- python39Packages.h5py-mpi
- python39Packages.mpi4py
- python39Packages.neuron-mpi
- quantum-espresso-mpi
- raxml-mpi
- scalapack
- scotch
- siesta-mpi
- slurm (slurm-full ,slurm-llnl ,slurm-llnl-full)
- slurm-spank-x11
- ucx

Broken packages seem to be unrelated to rdma-core update

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108114
base-commit: bd970a5e1736c3ef6b6914851ce76da8a8386570
