From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pwntools: 4.3.1 -> 4.5.0
Date: Sat, 15 May 2021 01:07:20 +0000
Message-ID: <123055.c841576328@nixpkgs.nixlore.dev>
In-Reply-To: <123055@nixpkgs.nixlore.dev>
References: <123055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123055#issuecomment-841576328
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123055` at 796fba9b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- pwntools (python38Packages.pwntools)
- python38Packages.colored-traceback
- python39Packages.colored-traceback
- python39Packages.pwntools

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pwntools/default.nix:87:0:
```
   |
87 |     description = "CTF framework and exploit development library";
   | ^
```
--------

Result of `nixpkgs-review pr 123055` at 796fba9b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- pwntools
- python38Packages.pwntools
- python39Packages.pwntools

  2 packages built successfully:

- python38Packages.colored-traceback
- python39Packages.colored-traceback

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pwntools/default.nix:87:0:
```
   |
87 |     description = "CTF framework and exploit development library";
   | ^
```
