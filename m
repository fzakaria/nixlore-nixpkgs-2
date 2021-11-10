From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: add ocaml end user doc to nixpkgs manual
Date: Wed, 10 Nov 2021 00:15:35 +0000
Message-ID: <145100.rc746148471@nixpkgs.nixlore.dev>
In-Reply-To: <145100.patch.45a79f2d937d@nixpkgs.nixlore.dev>
References: <145100@nixpkgs.nixlore.dev> <145100.patch.45a79f2d937d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145100#discussion_r746148471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
> @@ -1,5 +1,31 @@
> [...]
> +OCaml applications are usually available top-level, and not inside `ocamlPackages`. Notable exceptions are build tools that must be built with the same compiler version as the compiler you intend to use like `dune` or `ocaml-lsp`.
> +
> +To open a shell able to build a typical OCaml project, put the dependencies in `buildInputs` and add `ocamlPackages.ocaml` and `ocamlPackages.findlib` to `nativeBuildInputs` at least.
> +For example:
> +```nix
> +let
> + pkgs = import <nixpkgs> {};
> + # choose the ocaml version you want below

```suggestion
 # choose the ocaml version you want to use
```
