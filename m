From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.getopt: init at 20120615
Date: Wed, 07 Jul 2021 11:40:03 +0000
Message-ID: <129511.rc665290282@nixpkgs.nixlore.dev>
In-Reply-To: <129511.patch.f27f81d59a91@nixpkgs.nixlore.dev>
References: <129511@nixpkgs.nixlore.dev> <129511.patch.f27f81d59a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129511#discussion_r665290282
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/getopt/default.nix b/pkgs/development/ocaml-modules/getopt/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, ocaml, findlib, ocamlbuild }:
> +
> +stdenv.mkDerivation {
> +  pname = "getopt";
> +  version = "20120615";
> +
> +  src = builtins.fetchurl {

What can I do about this? The newest tag on github seems to be from 2004.
