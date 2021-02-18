From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah: 1.19.4 -> 1.19.6
Date: Thu, 18 Feb 2021 22:46:49 +0000
Message-ID: <113653.c781685547@nixpkgs.nixlore.dev>
In-Reply-To: <113653@nixpkgs.nixlore.dev>
References: <113653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113653#issuecomment-781685547
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113653` at 28f5b52a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- buildah
- buildah-unwrapped <https://gist.github.com/0d357bb3c10e76735705a5857cbda4d4>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/buildah/default.nix:29:5:
```
   |
29 |     ../../../applications/virtualization/podman/remove-unconfigured-runtime-warn.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 113653` at 28f5b52a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- buildah
- buildah-unwrapped <https://gist.github.com/d7122f46157fc36e9b09c675ac9b9349>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/buildah/default.nix:29:5:
```
   |
29 |     ../../../applications/virtualization/podman/remove-unconfigured-runtime-warn.patch
   |     ^
```
