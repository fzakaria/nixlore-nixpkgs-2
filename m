From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.whitenoise: 5.2.0 -> 5.3.0
Date: Sat, 21 Aug 2021 07:07:51 +0000
Message-ID: <134884.c903072616@nixpkgs.nixlore.dev>
In-Reply-To: <134884@nixpkgs.nixlore.dev>
References: <134884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134884#issuecomment-903072616
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134884` at c0fe8642 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.graphite-web <https://gist.github.com/d7e62234470161f54f759a4e4daf00f7>
- python39Packages.graphite-web <https://gist.github.com/fb8912ee05f497dfef108e115cf9db6d>

  5 packages built successfully:

- paperless-ng
- python38Packages.flask-common
- python38Packages.whitenoise
- python39Packages.flask-common
- python39Packages.whitenoise

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/whitenoise/default.nix:17:0:
```
   |
17 |     description = "Radically simplified static file serving for WSGI applications";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/whitenoise/default.nix:16:3:
```
   |
16 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
