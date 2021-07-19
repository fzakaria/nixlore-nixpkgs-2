From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.getopt: init at 20120615
Date: Mon, 19 Jul 2021 11:29:15 +0000
Message-ID: <129511.rc672215566@nixpkgs.nixlore.dev>
In-Reply-To: <129511.rc665290282@nixpkgs.nixlore.dev>
References: <129511@nixpkgs.nixlore.dev> <129511.rc665290282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129511#discussion_r672215566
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

I realize that I might have been less than clear in what I meant. I have this fork of the library: https://github.com/ulrikstrid/ocaml-getopt/
Would it be okay to use that as the nixpkg? Not using getopt is not an option for ligo currently
