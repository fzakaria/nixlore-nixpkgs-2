From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hwloc: 2.4.1 -> 2.5.0
Date: Wed, 16 Jun 2021 16:52:32 +0000
Message-ID: <127077.c862545803@nixpkgs.nixlore.dev>
In-Reply-To: <127077@nixpkgs.nixlore.dev>
References: <127077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127077#issuecomment-862545803
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127077` at d04f6dc4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages marked as broken and skipped:

- grass
- mpich
- mvapich
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.fipy
- python38Packages.pygmt
- python38Packages.streamz
- python38Packages.stumpy
- python38Packages.tensorflowWithCuda
- python39Packages.dask-gateway
- python39Packages.dask-jobqueue
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.fipy
- python39Packages.pygmt
- python39Packages.streamz
- python39Packages.tensorflowWithCuda
- qlandkartegt

  3 packages failed to build:

- openmodelica <https://gist.github.com/dfc13c5a18d6367237ac7a6c2d98aff3>
- python38Packages.pyslurm <https://gist.github.com/f0be454e066dbfcf95a1312fb953a50c>
- python39Packages.pyslurm <https://gist.github.com/980e54d67212d24a99e90b9c103bac4e>

  90 packages skipped due to time constraints:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cdo
- cloudcompare
- elmerfem
- ezminc
- freecad
- gdal (python38Packages.gdal)
- gdal_2
- getdp
- globalarrays
- ...

  42 packages built successfully:

- EBTKS
- bicgl
- bicpl
- conglomerate
- eccodes
- hdf5-mpi
- highfive-mpi
- hpcg
- hpl
- hwloc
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
- pmix
- python38Packages.boltztrap2
- python38Packages.fenics
- python38Packages.h5netcdf
- python38Packages.meshio
- python38Packages.mpi4py
- python38Packages.netcdf4
- python38Packages.wrf-python
- python39Packages.boltztrap2
- python39Packages.eccodes
- python39Packages.fenics
- python39Packages.h5netcdf
- python39Packages.meshio
- python39Packages.mpi4py
- python39Packages.netcdf4
- python39Packages.wrf-python
- scotch
- slurm
- slurm-spank-x11

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
