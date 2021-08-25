From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.stravalib: 0.10.2 -> 0.10.4
Date: Wed, 25 Aug 2021 10:14:14 +0000
Message-ID: <135366.c905368448@nixpkgs.nixlore.dev>
In-Reply-To: <135366@nixpkgs.nixlore.dev>
References: <135366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135366#issuecomment-905368448
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135366` at da9ca192 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.stravalib
- python39Packages.stravalib

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/stravalib/default.nix:38:0:
```
   |
38 |     description = "Python library for interacting with Strava v3 REST API";
   | ^
```
--------

Result of `nixpkgs-review pr 135366` at da9ca192 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.stravalib
- python39Packages.stravalib

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/stravalib/default.nix:38:0:
```
   |
38 |     description = "Python library for interacting with Strava v3 REST API";
   | ^
```
