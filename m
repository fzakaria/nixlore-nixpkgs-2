From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.b2sdk: 1.9.0 -> 1.11.0
Date: Wed, 07 Jul 2021 19:57:39 +0000
Message-ID: <129550.c875890131@nixpkgs.nixlore.dev>
In-Reply-To: <129550@nixpkgs.nixlore.dev>
References: <129550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129550#issuecomment-875890131
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129550` at 2701284c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- backblaze-b2 <https://gist.github.com/b96a5b0dfc13dbb6c9d3dcb007db1610>

  5 packages built successfully:

- deja-dup
- duplicity
- duply
- python38Packages.b2sdk
- python39Packages.b2sdk

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/b2sdk/default.nix:62:3:
```
   |
62 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129550` at 2701284c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- backblaze-b2 <https://gist.github.com/bd4ab31a3a29dbb87c2eea7d1b70166a>

  5 packages built successfully:

- deja-dup
- duplicity
- duply
- python38Packages.b2sdk
- python39Packages.b2sdk

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/b2sdk/default.nix:62:3:
```
   |
62 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
