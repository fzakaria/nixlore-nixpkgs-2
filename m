From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.angr: 9.0.8761 -> 9.0.9031
Date: Thu, 15 Jul 2021 01:07:48 +0000
Message-ID: <130228.c880311267@nixpkgs.nixlore.dev>
In-Reply-To: <130228@nixpkgs.nixlore.dev>
References: <130228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130228#issuecomment-880311267
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130228` at 8a80d965 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- python38Packages.ailment <https://gist.github.com/a0f3ba7ab23a29e96e0ba87987baa01a>
- python38Packages.angr <https://gist.github.com/4ee436a26a384ae5fe2c355d1464ded9>
- python38Packages.angrop <https://gist.github.com/50509cef26e3746f75962e3f40262bff>
- python38Packages.cle <https://gist.github.com/6cab8baaa2512d86d7212f465c50110b>
- python38Packages.pyvex <https://gist.github.com/7111c4c859a0bcc9cf851915a8b503cf>
- python39Packages.ailment <https://gist.github.com/6e924708baeedc413a23288d84246b9d>
- python39Packages.angr <https://gist.github.com/d80cda0c2b90df9c6e0bf115cf20be9f>
- python39Packages.angrop <https://gist.github.com/fcfaa2b5e8782e346a36c7093f3ae277>
- python39Packages.cle <https://gist.github.com/41d1ca048536c0cc384ffe95b2343f6b>
- python39Packages.pyvex <https://gist.github.com/bce218d600eeb93d321d2869e6af3dc5>

  6 packages built successfully:

- python38Packages.archinfo
- python38Packages.claripy
- python38Packages.nampa
- python39Packages.archinfo
- python39Packages.claripy
- python39Packages.nampa

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ailment/default.nix:27:0:
```
   |
27 |     description = "The angr Intermediate Language";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130228` at 8a80d965 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages built successfully:

- python38Packages.ailment
- python38Packages.angr
- python38Packages.angrop
- python38Packages.archinfo
- python38Packages.claripy
- python38Packages.cle
- python38Packages.nampa
- python38Packages.pyvex
- python39Packages.ailment
- python39Packages.angr
- python39Packages.angrop
- python39Packages.archinfo
- python39Packages.claripy
- python39Packages.cle
- python39Packages.nampa
- python39Packages.pyvex

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ailment/default.nix:27:0:
```
   |
27 |     description = "The angr Intermediate Language";
   | ^
```
