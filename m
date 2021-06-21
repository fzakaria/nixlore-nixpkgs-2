From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: make fortran support optional, disable fortran on aarch64-darwin
Date: Mon, 21 Jun 2021 19:03:13 +0000
Message-ID: <127694.c865272591@nixpkgs.nixlore.dev>
In-Reply-To: <127694@nixpkgs.nixlore.dev>
References: <127694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127694#issuecomment-865272591
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127694` at 33d3f270 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages marked as broken and skipped:

- grass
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

  2 packages failed to build:

- python38Packages.fenics <https://gist.github.com/d30c8d9052673e904d119e7e1bf64f31>
- python39Packages.fenics <https://gist.github.com/b9722c20d50ad6b7323a16b55bb3cfad>

  83 packages skipped due to time constraints:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cdo
- cloudcompare
- elmerfem
- ezminc
- freecad
- gdal (python38Packages.gdal)
- gdal_2
- globalarrays
- gplates
- ...

  40 packages built successfully:

- EBTKS
- bicgl
- bicpl
- conglomerate
- eccodes
- getdp
- grib-api
- hdf5-mpi
- highfive-mpi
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
- netcdffortran
- oobicpl
- parmetis
- python38Packages.boltztrap2
- python38Packages.h5netcdf
- python38Packages.h5py-mpi
- python38Packages.meshio
- python38Packages.mpi4py
- python38Packages.netcdf4
- python38Packages.wrf-python
- python39Packages.boltztrap2
- python39Packages.eccodes
- python39Packages.h5netcdf
- python39Packages.meshio
- python39Packages.mpi4py
- python39Packages.netcdf4
- python39Packages.wrf-python
- scotch

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
