From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: 2.4pre20201205_a5d85d0 -> 2.4pre20210308_1c0e3e4
Date: Mon, 01 Mar 2021 23:45:15 +0000
Message-ID: <114786.c788405622@nixpkgs.nixlore.dev>
In-Reply-To: <114786@nixpkgs.nixlore.dev>
References: <114786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114786#issuecomment-788405622
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114786` at ff6a54d1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- hydra-unstable <https://gist.github.com/0a22f85c2fef1436bdf673eb312911eb>

  3 packages built:

- nix-update <https://gist.github.com/cd8a7afdc19f488f586bdbf67436dc37>
- nixFlakes <https://gist.github.com/567c20af63462f6df737d74a42ec80da> (nixUnstable)
- nixpkgs-review <https://gist.github.com/95fb9ba948e532847f9b86457cc93358>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/nix/default.nix:203:16:
```
    |
203 |     patches = [(
    |                ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/nix/default.nix:66:17:
```
   |
66 |                 ./aws-sdk-cpp-TransferManager-ContentEncoding.patch
   |                 ^
```
