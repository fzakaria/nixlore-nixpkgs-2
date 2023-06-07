From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune_3: 3.7.1 -> 3.8.1
Date: Wed, 07 Jun 2023 22:01:38 +0000
Message-ID: <233595.rc1222219183@nixpkgs.nixlore.dev>
In-Reply-To: <233595.patch.c25207dfa7bd@nixpkgs.nixlore.dev>
References: <233595@nixpkgs.nixlore.dev> <233595.patch.c25207dfa7bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233595#discussion_r1222219183
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/dune/3.nix b/pkgs/development/tools/ocaml/dune/3.nix
> @@ -1,16 +1,16 @@
> -{ lib, stdenv, fetchurl, ocaml, findlib, darwin, ocaml-lsp }:
> +{ lib, stdenv, fetchurl, ocaml, findlib, darwin, ocaml-lsp, fetchFromGitHub }:

```suggestion
{ lib, stdenv, fetchurl, ocaml, findlib, darwin, ocaml-lsp }:
```
