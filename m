From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 6.4.5 -> 7.5.2
Date: Wed, 16 Jun 2021 04:33:05 +0000
Message-ID: <126996.c862031087@nixpkgs.nixlore.dev>
In-Reply-To: <126996@nixpkgs.nixlore.dev>
References: <126996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126996#issuecomment-862031087
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126996` at 535c5c39 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- hydra-unstable <https://gist.github.com/4c30526e5429c6ed106481f35a74e78f>
- python38Packages.tiledb <https://gist.github.com/2de320a85cb4415539c16a7c3faee71a>
- python39Packages.tiledb <https://gist.github.com/4ca5398a68a243a6e5cf74b02a682a0e>

  4 packages built successfully:

- cloudcompare
- libpqxx
- pdal
- tiledb

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126996` at eaac0811 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- hydra-unstable <https://gist.github.com/ed0afbf8e4b8f21b403376b801dc2dd7>
- python38Packages.tiledb <https://gist.github.com/8b350d342c7dbbabaf1f9f11f8507277>
- python39Packages.tiledb <https://gist.github.com/e258a9bdef9471421b6a06d8e82172b4>

  6 packages built successfully:

- cloudcompare
- libpqxx
- pdal
- tiledb
- unity3d
- unityhub

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`configureFlags` cannot contain spaces, please use `configureFlagsArray` in Bash.

Near pkgs/development/libraries/libpqxx/default.nix:21:3:
```
   |
21 |   configureFlags = [ "--enable-shared --disable-documentation" ];
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
