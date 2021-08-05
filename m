From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: 2.4pre20210707_02dd6bb -> 2.4pre20210802_47e96bb
Date: Thu, 05 Aug 2021 07:27:46 +0000
Message-ID: <132739.c893231759@nixpkgs.nixlore.dev>
In-Reply-To: <132739@nixpkgs.nixlore.dev>
References: <132739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132739#issuecomment-893231759
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132739` at 4a45a905 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- hydra-unstable <https://gist.github.com/ef9e01f9161f743bcefa4610de38c490>

  3 packages built successfully:

- nix-update
- nixUnstable
- nixpkgs-review

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132739` at f578589a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- hydra-unstable <https://gist.github.com/5a25cfcef57194d5181e3bb88cd933ec>

  3 packages built successfully:

- nix-update
- nixUnstable
- nixpkgs-review

  2 suggestions:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/tools/package-management/nix/default.nix:211:15:
```
    |
211 |         url = https://github.com/hercules-ci/nix/raw/5c58d84a76d96f269e3ff1e72c9c9ba5f68576af/boehmgc-coroutine-sp-fallback.diff;
    |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/package-management/nix/default.nix:74:17:
```
   |
74 |                 ./aws-sdk-cpp-TransferManager-ContentEncoding.patch
   |                 ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
