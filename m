From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mautrix-telegram: 0.9.0 -> 0.10.0
Date: Mon, 14 Jun 2021 21:33:35 +0000
Message-ID: <126872.c861011156@nixpkgs.nixlore.dev>
In-Reply-To: <126872@nixpkgs.nixlore.dev>
References: <126872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126872#issuecomment-861011156
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126872` at 3ca4e7a5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- mautrix-signal <https://gist.github.com/038fe726859a45dd5947728d82d2d720>

  5 packages built successfully:

- mautrix-telegram
- python38Packages.mautrix (python38Packages.mautrix-appservice)
- python38Packages.telethon
- python39Packages.mautrix (python39Packages.mautrix-appservice)
- python39Packages.telethon

  5 suggestions:

- warning: unused-argument

Unused argument: `async_generator`.
Near pkgs/development/python-modules/telethon/default.nix:1:48:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, openssl, async_generator, rsa, pyaes, pythonOlder }:
  |                                                ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/servers/mautrix-telegram/default.nix:70:0:
```
   |
70 |     description = "A Matrix-Telegram hybrid puppeting/relaybot bridge";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/mautrix-telegram/default.nix:24:15:
```
   |
24 |   patches = [ ./0001-Re-add-entrypoint.patch ./0002-Don-t-depend-on-pytest-runner.patch ];
   |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/mautrix-telegram/default.nix:24:46:
```
   |
24 |   patches = [ ./0001-Re-add-entrypoint.patch ./0002-Don-t-depend-on-pytest-runner.patch ];
   |                                              ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/telethon/default.nix:30:0:
```
   |
30 |     description = "Full-featured Telegram client library for Python 3";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126872` at 3ca4e7a5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- mautrix-signal <https://gist.github.com/d8c2f1a723764f7360369f7e57207646>

  5 packages built successfully:

- mautrix-telegram
- python38Packages.mautrix (python38Packages.mautrix-appservice)
- python38Packages.telethon
- python39Packages.mautrix (python39Packages.mautrix-appservice)
- python39Packages.telethon

  5 suggestions:

- warning: unused-argument

Unused argument: `async_generator`.
Near pkgs/development/python-modules/telethon/default.nix:1:48:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, openssl, async_generator, rsa, pyaes, pythonOlder }:
  |                                                ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/servers/mautrix-telegram/default.nix:70:0:
```
   |
70 |     description = "A Matrix-Telegram hybrid puppeting/relaybot bridge";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/telethon/default.nix:30:0:
```
   |
30 |     description = "Full-featured Telegram client library for Python 3";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/mautrix-telegram/default.nix:24:15:
```
   |
24 |   patches = [ ./0001-Re-add-entrypoint.patch ./0002-Don-t-depend-on-pytest-runner.patch ];
   |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/mautrix-telegram/default.nix:24:46:
```
   |
24 |   patches = [ ./0001-Re-add-entrypoint.patch ./0002-Don-t-depend-on-pytest-runner.patch ];
   |                                              ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
