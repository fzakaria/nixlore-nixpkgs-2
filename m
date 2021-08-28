From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.aiolifx: 0.6.9 -> 0.6.10
Date: Sat, 28 Aug 2021 01:55:56 +0000
Message-ID: <135993.c907549171@nixpkgs.nixlore.dev>
In-Reply-To: <135993@nixpkgs.nixlore.dev>
References: <135993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135993#issuecomment-907549171
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135993` at f58cfd33 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.aiolifx
- python38Packages.aiolifx-effects
- python39Packages.aiolifx
- python39Packages.aiolifx-effects

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aiolifx/default.nix:28:0:
```
   |
28 |     description = "API for local communication with LIFX devices over a LAN with asyncio";
   | ^
```
--------

Result of `nixpkgs-review pr 135993` at f58cfd33 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.aiolifx
- python38Packages.aiolifx-effects
- python39Packages.aiolifx
- python39Packages.aiolifx-effects

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aiolifx/default.nix:28:0:
```
   |
28 |     description = "API for local communication with LIFX devices over a LAN with asyncio";
   | ^
```
