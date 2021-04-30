From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: pre20210326_dd77f71 -> pre20210429_d15a196
Date: Fri, 30 Apr 2021 13:03:12 +0000
Message-ID: <121263.c830079789@nixpkgs.nixlore.dev>
In-Reply-To: <121263@nixpkgs.nixlore.dev>
References: <121263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121263#issuecomment-830079789
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121263` at 5ce13431 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- dydisnix <https://gist.github.com/35f8de1223afcf6ab73c7c23da6709ec>
- hydra-unstable <https://gist.github.com/2143e6fe14ee6e397383ec517e4f8abc>

  6 packages built successfully:

- disnix
- disnixos
- nix-direnv
- nix-update
- nixFlakes (nixUnstable)
- nixpkgs-review

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121263` at 5ce13431 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- dydisnix <https://gist.github.com/411578d2eb25de60e645032b1f3f096b>
- hydra-unstable <https://gist.github.com/989c844440cfdbde52b0ab5fe8b71cb1>

  6 packages built successfully:

- disnix
- disnixos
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
Near pkgs/tools/package-management/nix/default.nix:67:17:
```
   |
67 |                 ./aws-sdk-cpp-TransferManager-ContentEncoding.patch
   |                 ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
