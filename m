From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocamlgraph: 1.8.8 -> 2.0.0
Date: Sat, 19 Jun 2021 20:27:34 +0000
Message-ID: <126703.rc654836851@nixpkgs.nixlore.dev>
In-Reply-To: <126703.patch.7c4207334ece@nixpkgs.nixlore.dev>
References: <126703@nixpkgs.nixlore.dev> <126703.patch.7c4207334ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126703#discussion_r654836851
X-GitHub-Login: vbgl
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

```suggestion
  inherit (ocamlgraph) version src useDune2 meta;
```
