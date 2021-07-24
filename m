From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.channels: 3.0.3 -> 3.0.4
Date: Sat, 24 Jul 2021 14:58:03 +0000
Message-ID: <131277.c886064735@nixpkgs.nixlore.dev>
In-Reply-To: <131277@nixpkgs.nixlore.dev>
References: <131277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131277#issuecomment-886064735
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131277` at 43ced3ef run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.channels
- python38Packages.channels-redis
- python39Packages.channels
- python39Packages.channels-redis

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/channels/default.nix:19:0:
```
   |
19 |     description = "Brings event-driven capabilities to Django with a channel system";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/channels/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 131277` at 79953c4b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.channels
- python38Packages.channels-redis
- python39Packages.channels
- python39Packages.channels-redis
