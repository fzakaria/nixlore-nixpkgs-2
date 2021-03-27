From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: pre20210317_8a5203d -> pre20210326_dd77f71
Date: Sat, 27 Mar 2021 07:27:53 +0000
Message-ID: <117758.c808679094@nixpkgs.nixlore.dev>
In-Reply-To: <117758@nixpkgs.nixlore.dev>
References: <117758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117758#issuecomment-808679094
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117758` at 30050ab2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- hydra-unstable
- nix-direnv
- nix-update
- nixFlakes (nixUnstable)
- nixpkgs-review

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/nix/default.nix:205:16:
```
    |
205 |     patches = [(
    |                ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/nix/default.nix:68:17:
```
   |
68 |                 ./aws-sdk-cpp-TransferManager-ContentEncoding.patch
   |                 ^
```
--------

Result of `nixpkgs-review pr 117758` at 30050ab2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- hydra-unstable <https://gist.github.com/ddc85202c187ac7cfb8fc1c0b069cbe1>
- nix-direnv <https://gist.github.com/cdf45d58124085ba1c99a7003cb08b08>
- nix-update <https://gist.github.com/0c96e199f2b1e88a773b45208e6a7e80>
- nixFlakes <https://gist.github.com/e9445c3479ef92bd66aae2074cd28ef5> (nixUnstable)
- nixpkgs-review <https://gist.github.com/ae9c1db839b4e44a725c802a244c3644>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/nix/default.nix:205:16:
```
    |
205 |     patches = [(
    |                ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/nix/default.nix:68:17:
```
   |
68 |                 ./aws-sdk-cpp-TransferManager-ContentEncoding.patch
   |                 ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
