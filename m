From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: add util-linuxMinimal to nativeBuildInputs; skip flakey test
Date: Mon, 22 Mar 2021 23:30:51 +0000
Message-ID: <117295.c804464268@nixpkgs.nixlore.dev>
In-Reply-To: <117295@nixpkgs.nixlore.dev>
References: <117295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117295#issuecomment-804464268
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117295` at e9eab755 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 117295` at e9eab755 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
