From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-lsp: init at 2020-07-07
Date: Thu, 09 Jul 2020 07:07:39 +0000
Message-ID: <92675.rc452007771@nixpkgs.nixlore.dev>
In-Reply-To: <92675.patch.21dd804f922e@nixpkgs.nixlore.dev>
References: <92675@nixpkgs.nixlore.dev> <92675.patch.21dd804f922e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92675#discussion_r452007771
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocaml-lsp/default.nix b/pkgs/development/tools/ocaml/ocaml-lsp/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, fetchFromGitHub, ocamlPackages }:
> +
> +with ocamlPackages; buildDunePackage rec {

Does the version of OCaml used for compiling this LSP server matter? Should it be the same as the version used for development?

For merlin, e.g., it does matter and this is why the merlin package is inside `ocamlPackages` rather than taking it as argument.
