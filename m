From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electrum: 4.0.9 -> 4.1.1
Date: Fri, 02 Apr 2021 23:22:54 +0000
Message-ID: <118363.c812752253@nixpkgs.nixlore.dev>
In-Reply-To: <118363@nixpkgs.nixlore.dev>
References: <118363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118363#issuecomment-812752253
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118363` at 6a5279f7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- electrum

  2 packages built successfully:

- python38Packages.aiorpcx
- python39Packages.aiorpcx

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aiorpcx/default.nix:20:3:
```
   |
20 |   meta = {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aiorpcx/default.nix:21:0:
```
   |
21 |     description = "Transport, protocol and framing-independent async RPC client and server implementation";
   | ^
```
--------

Result of `nixpkgs-review pr 118363` at 6a5279f7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- electrum

  2 packages built successfully:

- python38Packages.aiorpcx
- python39Packages.aiorpcx

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aiorpcx/default.nix:21:0:
```
   |
21 |     description = "Transport, protocol and framing-independent async RPC client and server implementation";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aiorpcx/default.nix:20:3:
```
   |
20 |   meta = {
   |   ^
```
