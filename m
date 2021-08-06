From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 179 -> 180
Date: Fri, 06 Aug 2021 17:44:55 +0000
Message-ID: <132918.c894416791@nixpkgs.nixlore.dev>
In-Reply-To: <132918@nixpkgs.nixlore.dev>
References: <132918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132918#issuecomment-894416791
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132918` at a35341af run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- diffoscope
- diffoscopeMinimal

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/misc/diffoscope/default.nix:22:5:
```
   |
22 |     ./ignore_links.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 132918` at a35341af run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- diffoscopeMinimal

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/misc/diffoscope/default.nix:22:5:
```
   |
22 |     ./ignore_links.patch
   |     ^
```
