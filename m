From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.geoalchemy2: 0.9.0 -> 0.9.3
Date: Wed, 18 Aug 2021 14:24:01 +0000
Message-ID: <134639.c901159159@nixpkgs.nixlore.dev>
In-Reply-To: <134639@nixpkgs.nixlore.dev>
References: <134639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134639#issuecomment-901159159
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134639` at bd5d4ba5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.flask-admin <https://gist.github.com/4ab99b1ede89ca849fb834017a753b8e>
- python39Packages.flask-admin <https://gist.github.com/7668440940640a2d453c36b2a1ecc6c6>

  3 packages built successfully:

- buku
- python38Packages.geoalchemy2
- python39Packages.geoalchemy2

  3 suggestions:

- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/geoalchemy2/default.nix:7:3:
```
  |
7 | , pytest
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/geoalchemy2/default.nix:28:0:
```
   |
28 |     description = "Toolkit for working with spatial databases";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/geoalchemy2/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134639` at bd5d4ba5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.flask-admin <https://gist.github.com/d09c90532a0f2eb0df318cfcb935ea40>
- python39Packages.flask-admin <https://gist.github.com/30d6b164e7d78184e4c87313e5d95c53>

  3 packages built successfully:

- buku
- python38Packages.geoalchemy2
- python39Packages.geoalchemy2

  3 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/geoalchemy2/default.nix:28:0:
```
   |
28 |     description = "Toolkit for working with spatial databases";
   | ^
```
- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/geoalchemy2/default.nix:7:3:
```
  |
7 | , pytest
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/geoalchemy2/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
