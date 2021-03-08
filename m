From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah: 1.19.6 -> 1.19.8
Date: Mon, 08 Mar 2021 19:51:31 +0000
Message-ID: <115448.c793028737@nixpkgs.nixlore.dev>
In-Reply-To: <115448@nixpkgs.nixlore.dev>
References: <115448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115448#issuecomment-793028737
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115448` at ead47df2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- buildah
- buildah-unwrapped <https://gist.github.com/21cc82ab5e5ab9304cd8c394a0bf1895>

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

Result of `nixpkgs-review pr 115448` at ead47df2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- buildah
- buildah-unwrapped <https://gist.github.com/2ce06aba989a29e433af54b4afea3c72>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/buildah/default.nix:29:5:
```
   |
29 |     ../../../applications/virtualization/podman/remove-unconfigured-runtime-warn.patch
   |     ^
```
