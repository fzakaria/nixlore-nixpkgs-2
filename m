From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.crate: mark broken
Date: Mon, 12 Jul 2021 15:00:59 +0000
Message-ID: <130017.c878351436@nixpkgs.nixlore.dev>
In-Reply-To: <130017@nixpkgs.nixlore.dev>
References: <130017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130017#issuecomment-878351436
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130017` at 7563744e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- csvkit
- python38Packages.agate-sql
- python39Packages.agate-sql

  3 suggestions:

- warning: unused-argument

Unused argument: `nose`.
Near pkgs/development/python-modules/agate-sql/default.nix:8:3:
```
  |
8 | , nose
  |   ^
```
- warning: unused-argument

Unused argument: `crate`.
Near pkgs/development/python-modules/agate-sql/default.nix:7:3:
```
  |
7 | , crate
  |   ^
```
- warning: unused-argument

Unused argument: `geojson`.
Near pkgs/development/python-modules/agate-sql/default.nix:9:3:
```
  |
9 | , geojson
  |   ^
```
--------

Result of `nixpkgs-review pr 130017` at 7563744e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- csvkit
- python38Packages.agate-sql
- python39Packages.agate-sql

  3 suggestions:

- warning: unused-argument

Unused argument: `geojson`.
Near pkgs/development/python-modules/agate-sql/default.nix:9:3:
```
  |
9 | , geojson
  |   ^
```
- warning: unused-argument

Unused argument: `crate`.
Near pkgs/development/python-modules/agate-sql/default.nix:7:3:
```
  |
7 | , crate
  |   ^
```
- warning: unused-argument

Unused argument: `nose`.
Near pkgs/development/python-modules/agate-sql/default.nix:8:3:
```
  |
8 | , nose
  |   ^
```
