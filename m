From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 7.5.2 -> 7.6.0
Date: Sat, 14 Aug 2021 22:44:39 +0000
Message-ID: <134005.c898967421@nixpkgs.nixlore.dev>
In-Reply-To: <134005@nixpkgs.nixlore.dev>
References: <134005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134005#issuecomment-898967421
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134005` at 6adf758f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- pdal <https://gist.github.com/31afe08f7e79257f10b32ada0af18799>
- python38Packages.tiledb <https://gist.github.com/035da65da1268206640478b126cb7dfa>
- python39Packages.tiledb <https://gist.github.com/2c880cba2e5b2f7fc0818abeec7f020f>

  1 package skipped due to time constraints:

- cloudcompare

  2 packages built successfully:

- libpqxx
- tiledb

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134005` at 6adf758f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.tiledb <https://gist.github.com/84dbb60276b07839786789cf06b76fb0>
- python39Packages.tiledb <https://gist.github.com/6017295815cdd0a5c5fffd0ead1f7375>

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
