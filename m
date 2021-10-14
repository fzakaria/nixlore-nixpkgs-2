From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform_1_0: 1.0.8 -> 1.0.9
Date: Thu, 14 Oct 2021 23:15:28 +0000
Message-ID: <141676.c943831331@nixpkgs.nixlore.dev>
In-Reply-To: <141676@nixpkgs.nixlore.dev>
References: <141676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141676#issuecomment-943831331
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 141676` at e9cd6926 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- infracost
- terraform (terraform_1_0)
- terraform-full

  6 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:201:17:
```
    |
201 |     patches = [ ./provider-path-0_15.patch ];
    |                 ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:193:17:
```
    |
193 |     patches = [ ./provider-path-0_15.patch ];
    |                 ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:177:17:
```
    |
177 |     patches = [ ./provider-path.patch ];
    |                 ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:164:7:
```
    |
164 |       ./provider-path.patch
    |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:165:7:
```
    |
165 |       (fetchpatch {
    |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:185:17:
```
    |
185 |     patches = [ ./provider-path.patch ];
    |                 ^
```
--------

Result of `nixpkgs-review pr 141676` at e9cd6926 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- infracost
- terraform (terraform_1_0)
- terraform-full
- terraform_plugins_test

  6 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:201:17:
```
    |
201 |     patches = [ ./provider-path-0_15.patch ];
    |                 ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:164:7:
```
    |
164 |       ./provider-path.patch
    |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:193:17:
```
    |
193 |     patches = [ ./provider-path-0_15.patch ];
    |                 ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:185:17:
```
    |
185 |     patches = [ ./provider-path.patch ];
    |                 ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:177:17:
```
    |
177 |     patches = [ ./provider-path.patch ];
    |                 ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/terraform/default.nix:165:7:
```
    |
165 |       (fetchpatch {
    |       ^
```
