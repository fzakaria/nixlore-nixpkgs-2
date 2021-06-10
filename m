From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cudf: init 0.9
Date: Thu, 10 Jun 2021 19:47:34 +0000
Message-ID: <126483.rc649480687@nixpkgs.nixlore.dev>
In-Reply-To: <126483.rc649477818@nixpkgs.nixlore.dev>
References: <126483@nixpkgs.nixlore.dev> <126483.rc649477818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126483#discussion_r649480687
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cudf/default.nix b/pkgs/development/ocaml-modules/cudf/default.nix
> @@ -0,0 +1,52 @@
> +{ lib, fetchurl, stdenv, ocaml, ocamlbuild, findlib, ocaml_extlib, glib, perl, pkg-config, stdlib-shims, ounit }:
> +
> +stdenv.mkDerivation {
> +  pname = "ocaml-${ocaml.version}-cudf";

Done
