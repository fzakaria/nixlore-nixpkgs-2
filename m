From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dbf: init at 1.1.0
Date: Wed, 05 Jan 2022 14:23:35 +0000
Message-ID: <153488.rc778856107@nixpkgs.nixlore.dev>
In-Reply-To: <153488.rc778747142@nixpkgs.nixlore.dev>
References: <153488@nixpkgs.nixlore.dev> <153488.rc778747142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153488#discussion_r778856107
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dbf/default.nix b/pkgs/development/ocaml-modules/dbf/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, lib, buildDunePackage, fetchFromGitHub, ocaml, ppx_cstruct, rresult
> +, cstruct-unix, core_kernel }:
> +
> +buildDunePackage rec {
> +  pname = "dbf";
> +  version = "0.1.1";
> +
> +  minimumOCamlVersion = "4.02";

“minimum” works but 1. it is a grammatical error and 2. it changes the derivation hash (which is wrong at it is only meta-data). Only the correct spelling is documented.
