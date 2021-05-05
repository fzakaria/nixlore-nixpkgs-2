From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: 1.9.0 -> 1.10.0
Date: Wed, 05 May 2021 21:35:55 +0000
Message-ID: <121833.c833022942@nixpkgs.nixlore.dev>
In-Reply-To: <121833@nixpkgs.nixlore.dev>
References: <121833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121833#issuecomment-833022942
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121833` at ca91ae68 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

- python38Packages.fenics <https://gist.github.com/8be3a3e002aaf64d051b0f29160c9496>
- python39Packages.fenics <https://gist.github.com/004e0ce269746ae042faa6d3e266477c>

  68 packages skipped due to time constraints:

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
- python39Packages.meshio
- python39Packages.mpi4py
- python39Packages.netcdf4
- python39Packages.wrf-python
- pytrainer
- scotch
- ucx

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121833` at 8253affd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  28 packages marked as broken and skipped:

- googleearth-pro
- grass
- openspace
- python38Packages.arviz
- python38Packages.cntk
- python38Packages.dask-jobqueue
- python38Packages.dask-xgboost
- python38Packages.dftfit
- python38Packages.dm-sonnet
- python38Packages.geopandas
- ...

  5 packages failed to build:

- cntk <https://gist.github.com/ac872b2392ba238ed5be310e880cc9f8>
- python38Packages.fenics <https://gist.github.com/fc9f69935746a504e6f39b9e3fc850e7>
- python38Packages.pygmt <https://gist.github.com/0c3388c06227532699300b3959a40787>
- python39Packages.fenics <https://gist.github.com/ed922d7c933113fe167e74f0a8f2c0d5>
- python39Packages.pygmt <https://gist.github.com/57c90a0f977ef3b9bd94b5c9c1573fce>

  99 packages skipped due to time constraints:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cdo
- cloudcompare
- dl-poly-classic-mpi
- eccodes
- elmerfem
- ezminc
- freecad
- gdal_2
- getdp
- ...

  46 packages built successfully:

- EBTKS
- bicgl
- bicpl
- conglomerate
- gdal (python38Packages.gdal)
- gmt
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
- ncview
- netcdf
- netcdfcxx4
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.sparsersb
- oobicpl
- parmetis
- python38Packages.boltztrap2
- python38Packages.fipy
- python38Packages.h5netcdf
- python38Packages.meshio
- python38Packages.mpi4py
- python38Packages.netcdf4
- python38Packages.wrf-python
- python39Packages.boltztrap2
- python39Packages.fipy
- python39Packages.h5netcdf
- python39Packages.meshio
- python39Packages.mpi4py
- python39Packages.netcdf4
- python39Packages.wrf-python
- pytrainer
- raxml-mpi
- scotch
- ucx
- udig

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
