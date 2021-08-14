From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.flexmock: 0.10.4 -> 0.10.5
Date: Sat, 14 Aug 2021 15:21:38 +0000
Message-ID: <133820.c898907333@nixpkgs.nixlore.dev>
In-Reply-To: <133820@nixpkgs.nixlore.dev>
References: <133820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133820#issuecomment-898907333
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133820` at c6577117 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.ihatemoney <https://gist.github.com/980b161d5a799591a05146b8edc7b81f>
- python38Packages.sqlalchemy-continuum <https://gist.github.com/9d3d1f58d1e8b4d774183ec585689f12>
- python39Packages.ihatemoney <https://gist.github.com/08d01abcae9f9ce2099b5b1ff0431834>
- python39Packages.sqlalchemy-continuum <https://gist.github.com/feb88dc95e58efdfed1d9c576244bc0d>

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

Result of `nixpkgs-review pr 133820` at c6577117 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.ihatemoney <https://gist.github.com/7ea310b09b8c21ce407e26cda6c3f05e>
- python38Packages.sqlalchemy-continuum <https://gist.github.com/ba85890f85bee627f65ae9b89e290bb1>
- python39Packages.ihatemoney <https://gist.github.com/12534e6632cfa7f05bc453b82bf7b219>
- python39Packages.sqlalchemy-continuum <https://gist.github.com/7dc6acbacdcd29f8b41e2773a5a2845e>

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
