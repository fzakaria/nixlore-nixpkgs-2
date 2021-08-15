From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.gipc: 1.2.0 -> 1.3.0
Date: Sun, 15 Aug 2021 23:18:33 +0000
Message-ID: <134145.c899125463@nixpkgs.nixlore.dev>
In-Reply-To: <134145@nixpkgs.nixlore.dev>
References: <134145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134145#issuecomment-899125463
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134145` at f13f54cb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.gipc
- python39Packages.gipc

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/gipc/default.nix:19:0:
```
   |
19 |     description = "gevent-cooperative child processes and IPC";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/gipc/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 134145` at f13f54cb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.gipc
- python39Packages.gipc

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/gipc/default.nix:19:0:
```
   |
19 |     description = "gevent-cooperative child processes and IPC";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/gipc/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```
