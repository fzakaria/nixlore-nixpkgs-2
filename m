From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.acme: 1.5.0-patched -> 2.5.2
Date: Thu, 03 Jun 2021 06:39:15 +0000
Message-ID: <125467.c853612275@nixpkgs.nixlore.dev>
In-Reply-To: <125467@nixpkgs.nixlore.dev>
References: <125467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125467#issuecomment-853612275
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125467` at 5a912916 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- terraform-full
- terraform-providers.acme

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform-providers/default.nix:51:9:
```
   |
51 |         (fetchpatch {
   |         ^
```
--------

Result of `nixpkgs-review pr 125467` at 5a912916 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- terraform-full
- terraform-providers.acme

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform-providers/default.nix:51:9:
```
   |
51 |         (fetchpatch {
   |         ^
```
