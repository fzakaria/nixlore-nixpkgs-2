From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocamlgraph: 1.8.8 -> 2.0.0
Date: Sat, 19 Jun 2021 21:16:16 +0000
Message-ID: <126703.rc654841130@nixpkgs.nixlore.dev>
In-Reply-To: <126703.rc654836851@nixpkgs.nixlore.dev>
References: <126703@nixpkgs.nixlore.dev> <126703.rc654836851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126703#discussion_r654841130
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlgraph/gtk.nix b/pkgs/development/ocaml-modules/ocamlgraph/gtk.nix
> @@ -0,0 +1,14 @@
> +{ lib, callPackage, fetchurl, buildDunePackage, ocamlgraph, lablgtk, stdlib-shims, ... }:
> +
> +buildDunePackage rec {
> +  pname = "ocamlgraph_gtk";
> +  inherit (callPackage ./. { }) version src useDune2 meta;

Done
