From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.serapi: patch to fix COQPATH issue
Date: Thu, 26 Aug 2021 18:21:56 +0000
Message-ID: <135792.c906638243@nixpkgs.nixlore.dev>
In-Reply-To: <135792@nixpkgs.nixlore.dev>
References: <135792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135792#issuecomment-906638243
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135792` at 36f27f24 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- coqPackages.serapi

  4 suggestions:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/coq-modules/serapi/default.nix:58:16:
```
   |
58 |     homepage = https://github.com/ejgallego/coq-serapi;
   |                ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/coq-modules/serapi/default.nix:83:7:
```
   |
83 |       ./8.12.0+0.12.1.patch
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/coq-modules/serapi/default.nix:76:7:
```
   |
76 |       ./8.10.0+0.7.2.patch
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/coq-modules/serapi/default.nix:80:7:
```
   |
80 |       ./8.11.0+0.11.1.patch
   |       ^
```
--------

Result of `nixpkgs-review pr 135792` at 36f27f24 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- coqPackages.serapi

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/coq-modules/serapi/default.nix:83:7:
```
   |
83 |       ./8.12.0+0.12.1.patch
   |       ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/coq-modules/serapi/default.nix:58:16:
```
   |
58 |     homepage = https://github.com/ejgallego/coq-serapi;
   |                ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/coq-modules/serapi/default.nix:76:7:
```
   |
76 |       ./8.10.0+0.7.2.patch
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/coq-modules/serapi/default.nix:80:7:
```
   |
80 |       ./8.11.0+0.11.1.patch
   |       ^
```
