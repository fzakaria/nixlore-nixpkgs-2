From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ocaml packages/hacl star
Date: Mon, 19 Jul 2021 08:57:50 +0000
Message-ID: <130277.rc672116964@nixpkgs.nixlore.dev>
In-Reply-To: <130277.patch.4efb520719ea@nixpkgs.nixlore.dev>
References: <130277@nixpkgs.nixlore.dev> <130277.patch.4efb520719ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130277#discussion_r672116964
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hacl-star/raw.nix b/pkgs/development/ocaml-modules/hacl-star/raw.nix
> @@ -0,0 +1,51 @@
> +{ lib, which, stdenv, fetchzip, ocaml, findlib, hacl-star, ctypes, cppo }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ocaml${ocaml.version}-hacl-star-raw";
> +  version = "0.3.2";
> +
> +  src = fetchzip {

I guess you can use `fetchurl` here.
