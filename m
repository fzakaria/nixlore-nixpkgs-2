From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform_0_11: 0.11.14 -> 0.11.15
Date: Tue, 15 Jun 2021 05:08:39 +0000
Message-ID: <126909.c861173726@nixpkgs.nixlore.dev>
In-Reply-To: <126909@nixpkgs.nixlore.dev>
References: <126909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126909#issuecomment-861173726
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126909` at a4bfb6ab run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- terraform_0_11

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:126:9:
```
    |
126 |         (fetchpatch {
    |         ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:125:9:
```
    |
125 |         ./provider-path.patch
    |         ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:137:17:
```
    |
137 |     patches = [ ./provider-path.patch ];
    |                 ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:115:17:
```
    |
115 |     patches = [ ./provider-path.patch ];
    |                 ^
```
--------

Result of `nixpkgs-review pr 126909` at a4bfb6ab run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- terraform_0_11-full

  2 packages built successfully:

- terraform_0_11
- terraform_plugins_test

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:125:9:
```
    |
125 |         ./provider-path.patch
    |         ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:126:9:
```
    |
126 |         (fetchpatch {
    |         ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:137:17:
```
    |
137 |     patches = [ ./provider-path.patch ];
    |                 ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:115:17:
```
    |
115 |     patches = [ ./provider-path.patch ];
    |                 ^
```
