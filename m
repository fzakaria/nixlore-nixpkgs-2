From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.ppx_deriving: 4.5 -> 5.1 and related changes
Date: Sat, 09 Jan 2021 19:30:07 +0000
Message-ID: <108137.rc554463444@nixpkgs.nixlore.dev>
In-Reply-To: <108137.rc554340521@nixpkgs.nixlore.dev>
References: <108137@nixpkgs.nixlore.dev> <108137.rc554340521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108137#discussion_r554463444
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_deriving_yojson/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_yojson/default.nix
> @@ -1,25 +1,26 @@
> -{ lib, buildDunePackage, fetchFromGitHub, ppxfind, ounit
> -, ppx_deriving, yojson
> +{ lib, buildDunePackage, fetchFromGitHub
> +, ounit, ppxlib, ppx_deriving, yojson

Fixed.
