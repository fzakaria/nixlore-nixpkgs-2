From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.Rtree: 0.9.4 -> 0.9.7
Date: Mon, 18 Jan 2021 08:56:59 +0000
Message-ID: <109677.c762094931@nixpkgs.nixlore.dev>
In-Reply-To: <109677@nixpkgs.nixlore.dev>
References: <109677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109677#issuecomment-762094931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109677` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build and are new build failures:

- flatcam: log https://termbin.com/x8gd <https://termbin.com/x8gd>
- python37Packages.geopandas: log https://termbin.com/yh7w <https://termbin.com/yh7w>
- python37Packages.osmnx: log was empty
- python38Packages.geopandas: log https://termbin.com/p4x0 <https://termbin.com/p4x0>
- python38Packages.osmnx: log was empty

3 packages built:

- python37Packages.Rtree
- python38Packages.Rtree
- python39Packages.Rtree

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.Rtree:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'find_library('spatialindex_c')' doesn't match anything in file 'rtree/core.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python38Packages.Rtree:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'find_library('spatialindex_c')' doesn't match anything in file 'rtree/core.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python39Packages.Rtree:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'find_library('spatialindex_c')' doesn't match anything in file 'rtree/core.py'
```
Please check the offending substituteInPlace for typos or changes in source.
