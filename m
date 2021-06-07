From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.ipdb: Fix build
Date: Mon, 07 Jun 2021 14:39:56 +0000
Message-ID: <126072.c855993540@nixpkgs.nixlore.dev>
In-Reply-To: <126072@nixpkgs.nixlore.dev>
References: <126072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126072#issuecomment-855993540
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126072` at 68ab3b02 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- etebase-server (python38Packages.etebase-server ,python39Packages.etebase-server)
- python38Packages.drf-nested-routers
- python38Packages.ipdb
- python39Packages.drf-nested-routers
- python39Packages.ipdb

  1 suggestion:

- warning: unused-argument

Unused argument: `isPy27`.
Near pkgs/development/python-modules/ipdb/default.nix:6:3:
```
  |
6 | , isPy27
  |   ^
```
--------

Result of `nixpkgs-review pr 126072` at 68ab3b02 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- etebase-server (python38Packages.etebase-server ,python39Packages.etebase-server)
- python38Packages.drf-nested-routers
- python38Packages.ipdb
- python39Packages.drf-nested-routers
- python39Packages.ipdb

  1 suggestion:

- warning: unused-argument

Unused argument: `isPy27`.
Near pkgs/development/python-modules/ipdb/default.nix:6:3:
```
  |
6 | , isPy27
  |   ^
```
