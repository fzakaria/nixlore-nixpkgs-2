From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Package.mocket: 3.9.39 -> 3.9.40
Date: Wed, 17 Feb 2021 15:19:27 +0000
Message-ID: <113406.c780628007@nixpkgs.nixlore.dev>
In-Reply-To: <113406@nixpkgs.nixlore.dev>
References: <113406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113406#issuecomment-780628007
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113406` at 7a5d374a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python39Packages.geoip2
- python39Packages.sopel

  10 packages built:

- python37Packages.geoip2 <https://gist.github.com/14c5ec5b4173d4457e89fe3f8e792507>
- python37Packages.mocket <https://gist.github.com/7e4c3ced4322906633a804dd10899442>
- python37Packages.pook <https://gist.github.com/09cb81c7869207f497ac3e069c2205cf>
- python37Packages.sopel <https://gist.github.com/db5c91382cffc0b227b5140b7455230e>
- python38Packages.geoip2 <https://gist.github.com/965641a799692996999b37a31b9bc66d>
- python38Packages.mocket <https://gist.github.com/ce1761449c4b4f59a3803d11883601bf>
- python38Packages.pook <https://gist.github.com/a43ae326ee901d589aa13cd0e8d4ca60>
- python38Packages.sopel <https://gist.github.com/ee210b9c1f997775135f7794617a03cc>
- python39Packages.mocket <https://gist.github.com/bf511d74431d443095d7cc13cde33c68>
- python39Packages.pook <https://gist.github.com/bfb7d846cc7a18b3c16b4d2c02cf85e2>

  2 suggestions:

- warning: unused-argument

Unused argument: `importlib-metadata`.
Near pkgs/development/python-modules/mocket/default.nix:4:3:
```
  |
4 | , importlib-metadata
  |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/mocket/default.nix:5:3:
```
  |
5 | , python
  |   ^
```
--------

Result of `nixpkgs-review pr 113406` at 7a5d374a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python39Packages.geoip2
- python39Packages.sopel

  10 packages built:

- python37Packages.geoip2 <https://gist.github.com/61b35b8970f291c481406ded99aa0e18>
- python37Packages.mocket <https://gist.github.com/dcbc470ecc68a4fc1add5e37d118d755>
- python37Packages.pook <https://gist.github.com/851a1db465732ec55c5eb29986225c83>
- python37Packages.sopel <https://gist.github.com/77c756b747cb9a85d21abd1daec8a610>
- python38Packages.geoip2 <https://gist.github.com/792064527fd8533c549ac85283912b89>
- python38Packages.mocket <https://gist.github.com/1218cc85a78680504478f0a2138d50fe>
- python38Packages.pook <https://gist.github.com/19e3da17a859a6614347996ef373d4a1>
- python38Packages.sopel <https://gist.github.com/19d9436e9162d25c269615110732d10f>
- python39Packages.mocket <https://gist.github.com/764e3abf3da98aa3012d98e87ec1f209>
- python39Packages.pook <https://gist.github.com/b5a7e186b99803fbcbf47837c7e400db>

  2 suggestions:

- warning: unused-argument

Unused argument: `importlib-metadata`.
Near pkgs/development/python-modules/mocket/default.nix:4:3:
```
  |
4 | , importlib-metadata
  |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/mocket/default.nix:5:3:
```
  |
5 | , python
  |   ^
```
