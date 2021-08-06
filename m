From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-httpserver: 1.0.0 -> 1.0.1
Date: Fri, 06 Aug 2021 09:13:31 +0000
Message-ID: <132869.c894123867@nixpkgs.nixlore.dev>
In-Reply-To: <132869@nixpkgs.nixlore.dev>
References: <132869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132869#issuecomment-894123867
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132869` at a276e89b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.pytest-httpserver
- python38Packages.solax
- python39Packages.pytest-httpserver
- python39Packages.solax

  1 suggestion:

- warning: unused-argument

Unused argument: `pytest-asyncio`.
Near pkgs/development/python-modules/pytest-httpserver/default.nix:4:3:
```
  |
4 | , pytest-asyncio
  |   ^
```
--------

Result of `nixpkgs-review pr 132869` at a276e89b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.pytest-httpserver
- python38Packages.solax
- python39Packages.pytest-httpserver
- python39Packages.solax

  1 suggestion:

- warning: unused-argument

Unused argument: `pytest-asyncio`.
Near pkgs/development/python-modules/pytest-httpserver/default.nix:4:3:
```
  |
4 | , pytest-asyncio
  |   ^
```
