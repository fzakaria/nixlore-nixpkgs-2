From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orocos-kdl: 1.4.0 -> 1.5.0
Date: Mon, 14 Jun 2021 03:16:27 +0000
Message-ID: <126794.c860336467@nixpkgs.nixlore.dev>
In-Reply-To: <126794@nixpkgs.nixlore.dev>
References: <126794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126794#issuecomment-860336467
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126794` at 1677b29b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- orocos-kdl
- python38Packages.pykdl
- python39Packages.pykdl

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/pykdl/default.nix:1:32:
```
  |
1 | { lib, stdenv, toPythonModule, fetchpatch, cmake, orocos-kdl, eigen, python }:
  |                                ^
```
--------

Result of `nixpkgs-review pr 126794` at 6c85812f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- orocos-kdl
- python38Packages.pykdl
- python39Packages.pykdl
