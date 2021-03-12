From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfabric: 1.11.2 -> 1.12.0
Date: Fri, 12 Mar 2021 09:41:01 +0000
Message-ID: <115870.c797368616@nixpkgs.nixlore.dev>
In-Reply-To: <115870@nixpkgs.nixlore.dev>
References: <115870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115870#issuecomment-797368616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115870` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

22 packages marked as broken and skipped:

- openspace
- python38Packages.arviz
- python38Packages.cntk
- python38Packages.dask-xgboost
- python38Packages.dftfit
- python38Packages.dm-sonnet
- python38Packages.geopandas
- python38Packages.graph_nets
- python38Packages.lammps-cython
- python38Packages.optuna
- python38Packages.osmnx
- python38Packages.pymc3
- python38Packages.rl-coach
- python39Packages.cntk
- python39Packages.dask-xgboost
- python39Packages.dm-sonnet
- python39Packages.geopandas
- python39Packages.graph_nets
- python39Packages.lammps-cython
- python39Packages.optuna
- python39Packages.osmnx
- python39Packages.rl-coach

  6 packages failed to build and already failed to build on hydra master:

- cntk: log was empty
- mysql-workbench: log was empty
- python38Packages.cartopy: log was empty
- python38Packages.dask-jobqueue: log was empty
- python39Packages.cartopy: log was empty
- python39Packages.dask-jobqueue: log was empty

  1 package failed to build and are new build failure:

- grass: log was empty

126 packages built:

- EBTKS
- bicgl
- bicpl
- cdo
- cloudcompare
- conglomerate
- dl-poly-classic-mpi
- eccodes
- elmerfem
- ezminc
- gdal (python38Packages.gdal)
- gdal_2
- getdp
- globalarrays
- gmt
- gplates
- grib-api
- gromacsDoubleMpi
- gromacsMpi
- haskellPackages.mpi-hs
- haskellPackages.mpi-hs-binary
- haskellPackages.mpi-hs-cereal
- haskellPackages.mpi-hs-store
- hdf5-mpi
- highfive-mpi
- hpcg
- hpl
- inormalize
- ior
- lammps-mpi
- libLAS
- libfabric
- libminc
- librsb
- mapnik
- mapproxy
- merkaartor
- migrate
- minc_tools
- minc_widgets
- mni_autoreg
- mpi (openmpi)
- mpich
- n3
- nco
- ncview
- netcdf
- netcdf-mpi
- netcdfcxx4
- netcdffortran
- neuron-full
- neuron-mpi
- octavePackages.ncarray
- octavePackages.netcdf
- octopus
- oobicpl
- openmolcas
- openorienteering-mapper
- osmscout-server
- ovito
- paraview
- parmetis
- pdal
- perl530Packages.Tirex
- perl532Packages.Tirex
- postgresqlPackages.postgis (postgresql11Packages.postgis)
- precice
- python38Packages.boltztrap2
- python38Packages.dask-gateway
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.datashader
- python38Packages.distributed
- python38Packages.eccodes
- python38Packages.fenics
- python38Packages.fiona
- python38Packages.fipy
- python38Packages.h5netcdf
- python38Packages.h5py-mpi
- python38Packages.hoomd-blue
- python38Packages.labelbox
- python38Packages.meshio
- python38Packages.mpi4py
- python38Packages.netcdf4
- python38Packages.neuron-mpi
- python38Packages.pygmt
- python38Packages.python-mapnik
- python38Packages.rasterio
- python38Packages.sfepy
- python38Packages.streamz
- python38Packages.stumpy
- worldengine-cli (python38Packages.worldengine)
- python38Packages.wrf-python
- python39Packages.boltztrap2
- python39Packages.dask-gateway
- python39Packages.dask-mpi
- python39Packages.distributed
- python39Packages.eccodes
- python39Packages.fenics
- python39Packages.fiona
- python39Packages.fipy
- python39Packages.gdal
- python39Packages.h5netcdf
- python39Packages.h5py-mpi
- python39Packages.hoomd-blue
- python39Packages.labelbox
- python39Packages.meshio
- python39Packages.mpi4py
- python39Packages.netcdf4
- python39Packages.neuron-mpi
- python39Packages.pygmt
- python39Packages.python-mapnik
- python39Packages.rasterio
- python39Packages.sfepy
- python39Packages.streamz
- python39Packages.worldengine
- python39Packages.wrf-python
- qlandkartegt
- qmapshack
- quantum-espresso-mpi
- raxml-mpi
- saga
- scalapack
- scotch
- siesta-mpi
- udig

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

EBTKS:

warning: EvalError
Cannot evaluate attribute ‘EBTKS’ in ‘/nix/store/y2lx72wijzpsf3vay6dpdszw6knj9ahj-nixpkgs’.
