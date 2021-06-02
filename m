From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcelemental: backport upstream patch
Date: Wed, 02 Jun 2021 15:59:09 +0000
Message-ID: <125396.c853149066@nixpkgs.nixlore.dev>
In-Reply-To: <125396@nixpkgs.nixlore.dev>
References: <125396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125396#issuecomment-853149066
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125396` at 2229d603 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.qcelemental
- python39Packages.qcelemental

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/qcelemental/default.nix:1:39:
```
  |
1 | { buildPythonPackage, lib, fetchPypi, fetchpatch, numpy
  |                                       ^
```
--------

Result of `nixpkgs-review pr 125396` at 2229d603 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.qcelemental
- python38Packages.qcengine
- python39Packages.qcelemental
- python39Packages.qcengine

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/qcelemental/default.nix:1:39:
```
  |
1 | { buildPythonPackage, lib, fetchPypi, fetchpatch, numpy
  |                                       ^
```
