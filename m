From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opensimplex: remove unneeded dependencies
Date: Wed, 11 Aug 2021 05:10:23 +0000
Message-ID: <133451.c896505078@nixpkgs.nixlore.dev>
In-Reply-To: <133451@nixpkgs.nixlore.dev>
References: <133451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133451#issuecomment-896505078
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133451` at 1b3dba06 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.opensimplex
- python39Packages.opensimplex

  3 suggestions:

- warning: unused-argument

Unused argument: `twine`.
Near pkgs/development/python-modules/opensimplex/default.nix:7:3:
```
  |
7 | , twine
  |   ^
```
- warning: unused-argument

Unused argument: `autopep8`.
Near pkgs/development/python-modules/opensimplex/default.nix:4:3:
```
  |
4 | , autopep8
  |   ^
```
- warning: unused-argument

Unused argument: `pycodestyle`.
Near pkgs/development/python-modules/opensimplex/default.nix:6:3:
```
  |
6 | , pycodestyle
  |   ^
```
--------

Result of `nixpkgs-review pr 133451` at 74521637 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.opensimplex
- python39Packages.opensimplex
