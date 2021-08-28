From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.flexmock: 0.10.5 -> 0.10.8
Date: Sat, 28 Aug 2021 05:32:25 +0000
Message-ID: <136001.c907573680@nixpkgs.nixlore.dev>
In-Reply-To: <136001@nixpkgs.nixlore.dev>
References: <136001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136001#issuecomment-907573680
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136001` at 420f41f1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.ihatemoney <https://gist.github.com/dde30137f528cc9d060a79e90f068ae4>
- python38Packages.sqlalchemy-continuum <https://gist.github.com/46f5b8a177675decb0263b901b3f9acc>
- python39Packages.ihatemoney <https://gist.github.com/b30fb66b28b77c3203b6b99ca0c7d738>
- python39Packages.sqlalchemy-continuum <https://gist.github.com/f873493edabe2a86f4d4e6076d512d74>

  3 packages built successfully:

- borgmatic
- python38Packages.flexmock
- python39Packages.flexmock

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flexmock/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 136001` at 420f41f1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.ihatemoney <https://gist.github.com/ea1573a776a6a97e2a40490871d406bc>
- python38Packages.sqlalchemy-continuum <https://gist.github.com/428dc5117f3fbcce83e3464bf13a1920>
- python39Packages.ihatemoney <https://gist.github.com/8f554a05c225fa6687bf5c425b90aac1>
- python39Packages.sqlalchemy-continuum <https://gist.github.com/f60fd7a3f6d129d3b05e3bffeb69cc32>

  3 packages built successfully:

- borgmatic
- python38Packages.flexmock
- python39Packages.flexmock

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flexmock/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
