From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.12.1 -> 1.12.2
Date: Mon, 02 Aug 2021 16:49:46 +0000
Message-ID: <132434.c891175497@nixpkgs.nixlore.dev>
In-Reply-To: <132434@nixpkgs.nixlore.dev>
References: <132434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132434#issuecomment-891175497
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132434` at 3411c044 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pleroma <https://gist.github.com/ff762be2732c47e5bf895735025f6af7>

  4 packages built successfully:

- elixir (elixir_1_12)
- elixir_ls
- mix2nix
- plausible

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/interpreters/elixir/generic-builder.nix:28:3:
```
   |
28 |   name = "${baseName}-${version}";
   |   ^
```
Near pkgs/development/interpreters/elixir/generic-builder.nix:30:10:
```
   |
30 |   inherit src version debugInfo;
   |          ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132434` at 3411c044 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pleroma <https://gist.github.com/686fc4d2a8c25cea1dc0ff2d54d42211>

  3 packages built successfully:

- elixir (elixir_1_12)
- elixir_ls
- plausible

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
