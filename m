From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kind: patch for correct kernal module path
Date: Fri, 06 Aug 2021 15:10:33 +0000
Message-ID: <132902.c894327307@nixpkgs.nixlore.dev>
In-Reply-To: <132902@nixpkgs.nixlore.dev>
References: <132902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132902#issuecomment-894327307
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132902` at d3d32a6b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kind

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/kind/default.nix:16:15:
```
   |
16 |   patches = [ ./kernel-module-path.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 132902` at d3d32a6b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kind

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/kind/default.nix:16:15:
```
   |
16 |   patches = [ ./kernel-module-path.patch ];
   |               ^
```
