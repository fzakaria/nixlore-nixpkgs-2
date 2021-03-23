From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.incapsula-cracker-py3: init at 0.1.8.1
Date: Tue, 23 Mar 2021 23:01:15 +0000
Message-ID: <117412.c805325093@nixpkgs.nixlore.dev>
In-Reply-To: <117412@nixpkgs.nixlore.dev>
References: <117412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117412#issuecomment-805325093
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117412` at f7185657 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.incapsula-cracker-py3
- python39Packages.incapsula-cracker-py3

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/incapsula-cracker-py3/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/incapsula-cracker-py3/default.nix:22:0:
```
   |
22 |     description = "Bypass sites guarded with Incapsula";
   | ^
```
--------

Result of `nixpkgs-review pr 117412` at f7185657 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.incapsula-cracker-py3
- python39Packages.incapsula-cracker-py3

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/incapsula-cracker-py3/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/incapsula-cracker-py3/default.nix:22:0:
```
   |
22 |     description = "Bypass sites guarded with Incapsula";
   | ^
```
