From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucx: 1.11.1 -> 1.11.2, rdma-core: 36.0 -> 37.0
Date: Mon, 04 Oct 2021 22:18:20 +0000
Message-ID: <140527.c933899007@nixpkgs.nixlore.dev>
In-Reply-To: <140527@nixpkgs.nixlore.dev>
References: <140527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140527#issuecomment-933899007
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 140527` at 9b31a0ee run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages marked as broken and skipped:

- grass
- mvapich
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- python38Packages.fipy
- python38Packages.pygmt
- python38Packages.streamz
- python38Packages.stumpy
- python38Packages.tensorflowWithCuda
- python39Packages.dask-gateway
- python39Packages.dask-jobqueue
- python39Packages.dask-ml
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.fipy
- python39Packages.pygmt
- python39Packages.streamz
- python39Packages.stumpy
- python39Packages.tensorflowWithCuda
- qlandkartegt

  2 packages failed to build:

- python38Packages.pyslurm <https://gist.github.com/041c3c396a0c4022cf998c89c73a810b>
- python39Packages.pyslurm <https://gist.github.com/3468ccf98c258cabb942836fb16826db>

  88 packages skipped due to time constraints:

- bareos
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- cloudcompare
- eccodes
- elmerfem
- ezminc
- freecad
- gdal (python39Packages.gdal)
- ...

  46 packages built successfully:

- EBTKS
- bicgl
- bicpl
- cdo
- conglomerate
- grib-api
- hdf5-mpi
- highfive-mpi
- hp2p
- hpcg
- hpl
- inormalize
- ior
- libminc
- migrate
- minc_tools
- minc_widgets
- mni_autoreg
- mpi (openmpi)
- n3
- netcdf
- netcdfcxx4
- oobicpl
- parmetis
- pymol
- python38Packages.boltztrap2
- python38Packages.fenics
- python38Packages.h5netcdf
- python38Packages.meshio
- python38Packages.mpi4py
- python38Packages.netcdf4
- python38Packages.wrf-python
- python39Packages.boltztrap2
- python39Packages.fenics
- python39Packages.h5netcdf
- python39Packages.h5py-mpi
- python39Packages.meshio
- python39Packages.mpi4py
- python39Packages.netcdf4
- python39Packages.sunpy
- python39Packages.wrf-python
- rdma-core
- scotch
- slurm
- slurm-spank-x11
- ucx

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
