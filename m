From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcipher: fix cross build
Date: Wed, 04 Aug 2021 03:17:52 +0000
Message-ID: <132573.c892329129@nixpkgs.nixlore.dev>
In-Reply-To: <132573@nixpkgs.nixlore.dev>
References: <132573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132573#issuecomment-892329129
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132573` at 3e3e445d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python38Packages.patator <https://gist.github.com/b5897e46e4cabb072f1273397d0c14f3>

  7 packages built successfully:

- kmymoney
- python38Packages.pysqlcipher3
- qtox
- retroshare
- signal-desktop
- skrooge
- sqlcipher

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/sqlcipher/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132573` at 3e3e445d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- kmymoney
- python38Packages.pysqlcipher3
- qtox
- retroshare
- sqlcipher
