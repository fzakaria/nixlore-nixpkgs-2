From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vyper: 0.2.11 -> 0.2.15
Date: Wed, 28 Jul 2021 16:44:13 +0000
Message-ID: <131823.c888459205@nixpkgs.nixlore.dev>
In-Reply-To: <131823@nixpkgs.nixlore.dev>
References: <131823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131823#issuecomment-888459205
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131823` at 63510151 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
--------

Result of `nixpkgs-review pr 131823` at 63510151 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
