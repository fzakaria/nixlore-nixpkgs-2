From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ocaml packages/hacl star
Date: Mon, 19 Jul 2021 09:22:14 +0000
Message-ID: <130277.rc672134564@nixpkgs.nixlore.dev>
In-Reply-To: <130277.rc672116964@nixpkgs.nixlore.dev>
References: <130277@nixpkgs.nixlore.dev> <130277.rc672116964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130277#discussion_r672134564
X-GitHub-Login: ulrikstrid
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

Can't get it to work with `fetchurl` now, `fetchzip` works and I think you suggested that in the past?
