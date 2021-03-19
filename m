From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: pre20210308_1c0e3e4 -> pre20210317_8a5203d, nixos-rebuild: nix flake info -> nix flake metadata
Date: Fri, 19 Mar 2021 01:10:44 +0000
Message-ID: <116807.c802434106@nixpkgs.nixlore.dev>
In-Reply-To: <116807@nixpkgs.nixlore.dev>
References: <116807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116807#issuecomment-802434106
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116807` at 85f5d9a6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- hydra-unstable <https://gist.github.com/6164b777ce0774a3d85abb2525adf700>
- nix-direnv <https://gist.github.com/43a2d1863fc8ec88f2dbfb4ac5c7769f>
- nix-update <https://gist.github.com/8e9beb8eeea4b4c38951c8f0813fa732>
- nixFlakes <https://gist.github.com/4ca45305dba5988d7149a1dc283b425c> (nixUnstable)
- nixos-rebuild
- nixpkgs-review <https://gist.github.com/ea992f971434197577f0d958bf4f9bec>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/nix/default.nix:204:16:
```
    |
204 |     patches = [(
    |                ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/nix/default.nix:67:17:
```
   |
67 |                 ./aws-sdk-cpp-TransferManager-ContentEncoding.patch
   |                 ^
```
--------

Result of `nixpkgs-review pr 116807` at 85f5d9a6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- hydra-unstable <https://gist.github.com/12b285f1e080ba3a5ecf6cdf1d212060>
- nix-direnv <https://gist.github.com/43696c113c1685fe703df4b4799a4e07>
- nix-update <https://gist.github.com/e5a7eeb84c446855f259ca5390b21987>
- nixFlakes <https://gist.github.com/b53dbaba7aa7dbf5a05f60b961417037> (nixUnstable)
- nixpkgs-review <https://gist.github.com/f4bf71710432a6dd8d67921cb2aa377d>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/nix/default.nix:204:16:
```
    |
204 |     patches = [(
    |                ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/nix/default.nix:67:17:
```
   |
67 |                 ./aws-sdk-cpp-TransferManager-ContentEncoding.patch
   |                 ^
```
