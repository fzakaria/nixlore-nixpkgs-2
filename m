From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pyjwt1: 1.7.1 -> 2.1.0
Date: Mon, 13 Sep 2021 19:23:56 +0000
Message-ID: <137668.c918505202@nixpkgs.nixlore.dev>
In-Reply-To: <137668@nixpkgs.nixlore.dev>
References: <137668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137668#issuecomment-918505202
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137668` at 99d6a1a4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- nixops <https://gist.github.com/b628ed819c1dcefa26b0ae9db34d8f50>
- privacyidea <https://gist.github.com/918e774b1d7e4786268e7cb241ec6167>

  2 packages built successfully:

- python38Packages.pyjwt1
- python39Packages.pyjwt1

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pytest>=4.0.1,<5.0.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/pyjwt/1.nix:34:0:
```
   |
34 |     description = "JSON Web Token implementation in Python";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyjwt/1.nix:33:3:
```
   |
33 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137668` at 99d6a1a4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- nixops <https://gist.github.com/77194109fe3c1b525bf9850cce30d515>
- privacyidea <https://gist.github.com/57a710e84c8003c4a9ac2e879b8bb048>

  2 packages built successfully:

- python38Packages.pyjwt1
- python39Packages.pyjwt1

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pytest>=4.0.1,<5.0.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/pyjwt/1.nix:34:0:
```
   |
34 |     description = "JSON Web Token implementation in Python";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyjwt/1.nix:33:3:
```
   |
33 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
