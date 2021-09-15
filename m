From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.surepy: 0.7.1 -> 0.7.2
Date: Wed, 15 Sep 2021 21:05:03 +0000
Message-ID: <138049.c920375012@nixpkgs.nixlore.dev>
In-Reply-To: <138049@nixpkgs.nixlore.dev>
References: <138049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138049#issuecomment-920375012
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138049` at 7b3bc19b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant <https://gist.github.com/439e288cb9980438881f5b994279bb68>

  2 packages built successfully:

- python38Packages.surepy
- python39Packages.surepy

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'attrs = "^20.3.0"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/surepy/default.nix:62:0:
```
   |
62 |     description = "Python library to interact with the Sure Petcare API";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'click = "^7.1.2"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/surepy/default.nix:62:0:
```
   |
62 |     description = "Python library to interact with the Sure Petcare API";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 138049` at 7b3bc19b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant <https://gist.github.com/b7bf9eaed0c2b248e9690ddbff37a241>

  2 packages built successfully:

- python38Packages.surepy
- python39Packages.surepy

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'attrs = "^20.3.0"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/surepy/default.nix:62:0:
```
   |
62 |     description = "Python library to interact with the Sure Petcare API";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'click = "^7.1.2"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/surepy/default.nix:62:0:
```
   |
62 |     description = "Python library to interact with the Sure Petcare API";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
