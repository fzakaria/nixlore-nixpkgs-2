From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.gd4o: init at 1.0a5
Date: Mon, 18 Apr 2022 20:27:11 +0000
Message-ID: <169226.rc852389988@nixpkgs.nixlore.dev>
In-Reply-To: <169226.patch.f8663bd90897@nixpkgs.nixlore.dev>
References: <169226@nixpkgs.nixlore.dev> <169226.patch.f8663bd90897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169226#discussion_r852389988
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

```suggestion
  pname = "ocaml${ocaml.version}-gd4o";
```
