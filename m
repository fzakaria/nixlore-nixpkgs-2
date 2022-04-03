From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages treewide: strictDeps all packages
Date: Sun, 03 Apr 2022 14:31:43 +0000
Message-ID: <162385.rc841231333@nixpkgs.nixlore.dev>
In-Reply-To: <162385.r929681930@nixpkgs.nixlore.dev>
References: <162385@nixpkgs.nixlore.dev> <162385.r929681930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162385#discussion_r841231333
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pycaml/default.nix b/pkgs/development/ocaml-modules/pycaml/default.nix
> @@ -0,0 +1,50 @@
> +{ lib, stdenv, fetchurl, ocaml, findlib, ncurses, python2, ocaml_make }:

why are you reintroducing pycaml?
