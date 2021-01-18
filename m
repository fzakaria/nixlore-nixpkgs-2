From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.Rtree: 0.9.4 -> 0.9.7
Date: Mon, 18 Jan 2021 09:53:08 +0000
Message-ID: <109677.c762129642@nixpkgs.nixlore.dev>
In-Reply-To: <109677@nixpkgs.nixlore.dev>
References: <109677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109677#issuecomment-762129642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109677` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- flatcam

  2 packages failed to build and are new build failures:

- python37Packages.osmnx: log was empty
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
