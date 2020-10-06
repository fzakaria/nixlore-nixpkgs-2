From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.bap:_2.0.0_=E2=86=92_2.1.0?=
Date: Tue, 06 Oct 2020 03:10:37 +0000
Message-ID: <99360.rc499981595@nixpkgs.nixlore.dev>
In-Reply-To: <99360.patch.901c5dacee59@nixpkgs.nixlore.dev>
References: <99360@nixpkgs.nixlore.dev> <99360.patch.901c5dacee59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99360#discussion_r499981595
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bap/default.nix b/pkgs/development/ocaml-modules/bap/default.nix
> @@ -36,6 +41,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ ocaml findlib ocamlbuild ocaml_oasis
>                    llvm ppx_tools_versioned
> +		  z3

Nit: This indentation looks off.
