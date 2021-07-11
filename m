From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.getopt: init at 20120615
Date: Sun, 11 Jul 2021 08:54:20 +0000
Message-ID: <129511.rc667447222@nixpkgs.nixlore.dev>
In-Reply-To: <129511.rc665290282@nixpkgs.nixlore.dev>
References: <129511@nixpkgs.nixlore.dev> <129511.rc665290282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129511#discussion_r667447222
X-GitHub-Login: vbgl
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

Maybe suggest the LIGO’s developers to use a library that is maintained…
