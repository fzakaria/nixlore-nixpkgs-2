From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 3.0.0 -> 3.0.1
Date: Fri, 19 Feb 2021 01:09:54 +0000
Message-ID: <113662.c781743484@nixpkgs.nixlore.dev>
In-Reply-To: <113662@nixpkgs.nixlore.dev>
References: <113662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113662#issuecomment-781743484
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113662` at 92f9b27c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- podman
- podman-unwrapped <https://gist.github.com/235daa4fa406c43d137548537735ab0d>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/virtualization/podman/default.nix:29:5:
```
   |
29 |     ./remove-unconfigured-runtime-warn.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 113662` at 92f9b27c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- podman
- podman-unwrapped <https://gist.github.com/a46a3e87a77556e2302142ea62e6368d>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/virtualization/podman/default.nix:29:5:
```
   |
29 |     ./remove-unconfigured-runtime-warn.patch
   |     ^
```
