From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [21.05] nixUnstable: 2.4pre20210922 -> 2.4pre20211006 ; init lowdown-0-9
Date: Mon, 04 Oct 2021 21:11:15 +0000
Message-ID: <140522.c933858753@nixpkgs.nixlore.dev>
In-Reply-To: <140522@nixpkgs.nixlore.dev>
References: <140522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140522#issuecomment-933858753
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 140522` at a8dc6be3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- hydra-unstable
- lowdown-0-9
- nix-update
- nixUnstable
- nixpkgs-review
- rnix-lsp

--------

Result of `nixpkgs-review pr 140522` at a8dc6be3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- hydra-unstable
- lowdown-0-9
- nix-update
- nixUnstable
- nixpkgs-review
- rnix-lsp

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/package-management/nix/default.nix:67:17:
```
   |
67 |                 ./aws-sdk-cpp-TransferManager-ContentEncoding.patch
   |                 ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/tools/package-management/nix/default.nix:205:15:
```
    |
205 |         url = https://github.com/hercules-ci/nix/raw/5c58d84a76d96f269e3ff1e72c9c9ba5f68576af/boehmgc-coroutine-sp-fallback.diff;
    |               ^
```
