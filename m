From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfabric: 1.12.0 -> 1.12.1
Date: Mon, 05 Apr 2021 05:42:43 +0000
Message-ID: <118508.c813198719@nixpkgs.nixlore.dev>
In-Reply-To: <118508@nixpkgs.nixlore.dev>
References: <118508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118508#issuecomment-813198719
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118508` at 9af3213d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  29 packages marked as broken and skipped:

- grass
- openspace
- python38Packages.arviz
- python38Packages.cartopy
- python38Packages.cntk
- python38Packages.dask-jobqueue
- python38Packages.dask-xgboost
- python38Packages.dftfit
- python38Packages.dm-sonnet
- python38Packages.geopandas
- ...

  148 packages skipped due to time constraints:

- EBTKS
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- bicgl
- bicpl
- cdo
- cloudcompare
- cntk
- conglomerate
- dl-poly-classic-mpi
- eccodes
- ...

  1 package built successfully:

- libfabric

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/libfabric/default.nix:25:5:
```
   |
25 |     license = with licenses; [ gpl2 bsd2 ];
   |     ^
```
