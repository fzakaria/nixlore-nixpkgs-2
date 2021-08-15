From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 6.23.2 -> 6.23.3
Date: Sun, 15 Aug 2021 22:44:51 +0000
Message-ID: <134168.c899120627@nixpkgs.nixlore.dev>
In-Reply-To: <134168@nixpkgs.nixlore.dev>
References: <134168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134168#issuecomment-899120627
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134168` at a7554383 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- blockbook <https://gist.github.com/48f5aef19450e19ea6440403b6f7ef4a>

  1 package skipped due to time constraints:

- bareos

  4 packages built successfully:

- haskellPackages.rocksdb-haskell-jprupp
- haskellPackages.rocksdb-query
- rocksdb
- rocksdb_lite

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/rocksdb/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134168` at a7554383 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- blockbook <https://gist.github.com/49a84dd409649abb3d8e688e8a07678f>

  1 package skipped due to time constraints:

- bareos

  5 packages built successfully:

- haskellPackages.rocksdb-haskell-jprupp
- haskellPackages.rocksdb-query
- rocksdb
- rocksdb_lite
- sortmerna

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/rocksdb/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
