From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fastparquet: 0.5.0 -> 0.6.3
Date: Sat, 29 May 2021 12:18:50 +0000
Message-ID: <124862.c850823577@nixpkgs.nixlore.dev>
In-Reply-To: <124862@nixpkgs.nixlore.dev>
References: <124862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124862#issuecomment-850823577
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124862` at de49efc5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python38Packages.datashader

  3 packages built successfully:

- python38Packages.cramjam
- python38Packages.fastparquet
- python39Packages.cramjam

  5 suggestions:

- warning: unused-argument

Unused argument: `zstd`.
Near pkgs/development/python-modules/fastparquet/default.nix:2:76:
```
  |
2 | , cramjam, fsspec, thrift, pytestCheckHook, python-snappy, lz4, zstandard, zstd }:
  |                                                                            ^
```
- warning: unused-argument

Unused argument: `python-snappy`.
Near pkgs/development/python-modules/fastparquet/default.nix:2:45:
```
  |
2 | , cramjam, fsspec, thrift, pytestCheckHook, python-snappy, lz4, zstandard, zstd }:
  |                                             ^
```
- warning: unused-argument

Unused argument: `zstandard`.
Near pkgs/development/python-modules/fastparquet/default.nix:2:65:
```
  |
2 | , cramjam, fsspec, thrift, pytestCheckHook, python-snappy, lz4, zstandard, zstd }:
  |                                                                 ^
```
- warning: unused-argument

Unused argument: `lz4`.
Near pkgs/development/python-modules/fastparquet/default.nix:2:60:
```
  |
2 | , cramjam, fsspec, thrift, pytestCheckHook, python-snappy, lz4, zstandard, zstd }:
  |                                                            ^
```
- warning: unused-argument

Unused argument: `pipBuildHook`.
Near pkgs/development/python-modules/cramjam/default.nix:5:3:
```
  |
5 | , pipBuildHook
  |   ^
```
--------

Result of `nixpkgs-review pr 124862` at de49efc5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.cramjam
- python38Packages.datashader
- python38Packages.fastparquet
- python39Packages.cramjam

  5 suggestions:

- warning: unused-argument

Unused argument: `pipBuildHook`.
Near pkgs/development/python-modules/cramjam/default.nix:5:3:
```
  |
5 | , pipBuildHook
  |   ^
```
- warning: unused-argument

Unused argument: `zstd`.
Near pkgs/development/python-modules/fastparquet/default.nix:2:76:
```
  |
2 | , cramjam, fsspec, thrift, pytestCheckHook, python-snappy, lz4, zstandard, zstd }:
  |                                                                            ^
```
- warning: unused-argument

Unused argument: `python-snappy`.
Near pkgs/development/python-modules/fastparquet/default.nix:2:45:
```
  |
2 | , cramjam, fsspec, thrift, pytestCheckHook, python-snappy, lz4, zstandard, zstd }:
  |                                             ^
```
- warning: unused-argument

Unused argument: `lz4`.
Near pkgs/development/python-modules/fastparquet/default.nix:2:60:
```
  |
2 | , cramjam, fsspec, thrift, pytestCheckHook, python-snappy, lz4, zstandard, zstd }:
  |                                                            ^
```
- warning: unused-argument

Unused argument: `zstandard`.
Near pkgs/development/python-modules/fastparquet/default.nix:2:65:
```
  |
2 | , cramjam, fsspec, thrift, pytestCheckHook, python-snappy, lz4, zstandard, zstd }:
  |                                                                 ^
```
