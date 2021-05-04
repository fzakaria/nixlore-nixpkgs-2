From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lark-parser: 0.11.2 -> 0.11.3, python3Packages.cassandra-driver: 3.24.0 -> 3.25.0, pythonPackages.gremlinpython: unbreak
Date: Tue, 04 May 2021 17:48:42 +0000
Message-ID: <121719.c832126825@nixpkgs.nixlore.dev>
In-Reply-To: <121719@nixpkgs.nixlore.dev>
References: <121719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121719#issuecomment-832126825
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121719` at 5be8755b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.hypothesmith

  11 packages built successfully:

- charliecloud
- python38Packages.cassandra-driver
- python38Packages.gremlinpython
- python38Packages.hypothesmith
- python38Packages.lark-parser
- python38Packages.radish-bdd
- python39Packages.cassandra-driver
- python39Packages.gremlinpython
- python39Packages.lark-parser
- python39Packages.radish-bdd
- terraform-compliance

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/cassandra-driver/default.nix:1:53:
```
  |
1 | { stdenv, lib, buildPythonPackage, fetchFromGitHub, python, pythonOlder
  |                                                     ^
```
--------

Result of `nixpkgs-review pr 121719` at 5be8755b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.hypothesmith

  11 packages built successfully:

- charliecloud
- python38Packages.cassandra-driver
- python38Packages.gremlinpython
- python38Packages.hypothesmith
- python38Packages.lark-parser
- python38Packages.radish-bdd
- python39Packages.cassandra-driver
- python39Packages.gremlinpython
- python39Packages.lark-parser
- python39Packages.radish-bdd
- terraform-compliance

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/cassandra-driver/default.nix:1:53:
```
  |
1 | { stdenv, lib, buildPythonPackage, fetchFromGitHub, python, pythonOlder
  |                                                     ^
```
