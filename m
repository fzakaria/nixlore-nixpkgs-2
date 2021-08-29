From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.vyper: 0.2.15 -> 0.2.16
Date: Sun, 29 Aug 2021 09:03:02 +0000
Message-ID: <136086.c907756352@nixpkgs.nixlore.dev>
In-Reply-To: <136086@nixpkgs.nixlore.dev>
References: <136086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136086#issuecomment-907756352
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136086` at 1025f271 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.vyper
- vyper (python39Packages.vyper)

  2 suggestions:

- warning: unused-argument

Unused argument: `pytest-cov`.
Near pkgs/development/compilers/vyper/default.nix:2:31:
```
  |
2 | , pycryptodome, pytest-xdist, pytest-cov, recommonmark, semantic-version, sphinx
  |                               ^
```
- warning: unused-argument

Unused argument: `pytest-xdist`.
Near pkgs/development/compilers/vyper/default.nix:2:17:
```
  |
2 | , pycryptodome, pytest-xdist, pytest-cov, recommonmark, semantic-version, sphinx
  |                 ^
```
--------

Result of `nixpkgs-review pr 136086` at 1025f271 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.vyper
- vyper (python39Packages.vyper)

  2 suggestions:

- warning: unused-argument

Unused argument: `pytest-xdist`.
Near pkgs/development/compilers/vyper/default.nix:2:17:
```
  |
2 | , pycryptodome, pytest-xdist, pytest-cov, recommonmark, semantic-version, sphinx
  |                 ^
```
- warning: unused-argument

Unused argument: `pytest-cov`.
Near pkgs/development/compilers/vyper/default.nix:2:31:
```
  |
2 | , pycryptodome, pytest-xdist, pytest-cov, recommonmark, semantic-version, sphinx
  |                               ^
```
