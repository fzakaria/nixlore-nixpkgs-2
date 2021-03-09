From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: python2 -> python3
Date: Tue, 09 Mar 2021 05:02:05 +0000
Message-ID: <114918.c793399260@nixpkgs.nixlore.dev>
In-Reply-To: <114918@nixpkgs.nixlore.dev>
References: <114918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114918#issuecomment-793399260
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an (incomplete) report on aarch64.

-----------

Result of `nixpkgs-review pr 114918` at 8cb59eb1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  73 packages marked as broken and skipped:

- bareos
- openspace
- python37Packages.arviz
- python37Packages.dask-gateway
- python37Packages.dask-jobqueue
- python37Packages.dask-ml
- python37Packages.dask-mpi
- python37Packages.dask-xgboost
- python37Packages.datashader
- python37Packages.dftfit
- ...

  2 packages failed to build (pre-existing failure on hydra):

- netcdf
- gdal (python38Packages.gdal)

  109 packages skipped due to time constraints:

- EBTKS
- bicgl
- bicpl
- cdo
- ceph (ceph-dev)
- ceph-client
- cloudcompare
- conglomerate
- eccodes
- elmerfem
- ...

  13 packages built:

- hpcg
- hpl
- ior
- mpi (openmpi)
- parmetis
- python37Packages.mpi4py
- python38Packages.mpi4py
- python39Packages.mpi4py
- rdma-core
- scotch
- slurm
- slurm-spank-x11
- ucx
