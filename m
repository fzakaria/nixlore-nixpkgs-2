From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: 4.1.0 -> 4.1.1
Date: Tue, 27 Apr 2021 20:28:02 +0000
Message-ID: <120919.c827907691@nixpkgs.nixlore.dev>
In-Reply-To: <120919@nixpkgs.nixlore.dev>
References: <120919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120919#issuecomment-827907691
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120919` at 2ffbb9ba run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  41 packages marked as broken and skipped:

- grass
- openspace
- python38Packages.arviz
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.dftfit
- ...

  2 packages failed to build:

- python38Packages.fenics <https://gist.github.com/c6662751e8f7641977544d9a3b5adefc>
- python39Packages.fenics <https://gist.github.com/76d1614e33ec6da260c1dc382ebdbdb6>

  65 packages skipped due to time constraints:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cdo
- cloudcompare
- eccodes
- elmerfem
- ezminc
- freecad
- gdal_2
- getdp
- globalarrays
- ...

  39 packages built successfully:

- EBTKS
- bicgl
- bicpl
- conglomerate
- gdal (python38Packages.gdal)
- hdf5-mpi
- highfive-mpi
- hpcg
- hpl
- inormalize
- ior
- libminc
- librsb
- mapproxy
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
- python38Packages.boltztrap2
- python38Packages.h5netcdf
- python38Packages.meshio
- python38Packages.mpi4py
- python38Packages.netcdf4
- python38Packages.wrf-python
- python39Packages.boltztrap2
- python39Packages.h5netcdf
- python39Packages.h5py-mpi
- python39Packages.meshio
- python39Packages.mpi4py
- python39Packages.netcdf4
- python39Packages.wrf-python
- pytrainer
- scotch

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120919` at 2ffbb9ba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  27 packages marked as broken and skipped:

- grass
- openspace
- python38Packages.arviz
- python38Packages.cntk
- python38Packages.dask-jobqueue
- python38Packages.dask-xgboost
- python38Packages.dftfit
- python38Packages.dm-sonnet
- python38Packages.geopandas
- python38Packages.graph_nets
- ...

  4 packages failed to build:

- cntk <https://gist.github.com/27613fcb2efbf6f5bb76c8a5989074ac>
- python38Packages.pygmt <https://gist.github.com/bff8738740eaa216c84a20f600723b44>
- python39Packages.fenics <https://gist.github.com/c88d508b129dccb242a9367c310d5713>
- python39Packages.pygmt <https://gist.github.com/219810e94fd2b9beed3a7196c4156af5>

  92 packages skipped due to time constraints:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cdo
- cloudcompare
- conglomerate
- dl-poly-classic-mpi
- eccodes
- elmerfem
- ezminc
- freecad
- gdal_2
- ...

  51 packages built successfully:

- EBTKS
- bicgl
- bicpl
- gdal (python38Packages.gdal)
- gmt
- hdf5-mpi
- highfive-mpi
- hpcg
- hpl
- inormalize
- ior
- libminc
- librsb
- mapproxy
- minc_tools
- minc_widgets
- mni_autoreg
- mpi (openmpi)
- n3
- ncview
- netcdf
- netcdfcxx4
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.sparsersb
- oobicpl
- parmetis
- python38Packages.dask-gateway
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.distributed
- python38Packages.fipy
- python38Packages.h5netcdf
- python38Packages.meshio
- python38Packages.mpi4py
- python38Packages.netcdf4
- python38Packages.wrf-python
- python39Packages.boltztrap2
- python39Packages.dask-gateway
- python39Packages.dask-mpi
- python39Packages.distributed
- python39Packages.fipy
- python39Packages.h5netcdf
- python39Packages.meshio
- python39Packages.mpi4py
- python39Packages.netcdf4
- python39Packages.wrf-python
- pytrainer
- raxml-mpi
- scotch
- udig

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/openmpi/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, fetchpatch, gfortran, perl, libnl
  |                          ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
