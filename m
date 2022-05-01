From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.gd4o: init at 1.0a5
Date: Sun, 01 May 2022 13:10:36 +0000
Message-ID: <169226.rc862473508@nixpkgs.nixlore.dev>
In-Reply-To: <169226.rc852389988@nixpkgs.nixlore.dev>
References: <169226@nixpkgs.nixlore.dev> <169226.rc852389988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169226#discussion_r862473508
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gd4o/default.nix b/pkgs/development/ocaml-modules/gd4o/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchurl, ocaml, gd, freetype, findlib, zlib, libpng, libjpeg }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gd4o";

Can you please at least include the version of OCaml in the `pname`?
