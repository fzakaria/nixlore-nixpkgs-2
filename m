From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages treewide: strictDeps all packages
Date: Fri, 27 Jan 2023 20:28:12 +0000
Message-ID: <162385.rc1089400298@nixpkgs.nixlore.dev>
In-Reply-To: <162385.r1273423711@nixpkgs.nixlore.dev>
References: <162385@nixpkgs.nixlore.dev> <162385.r1273423711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162385#discussion_r1089400298
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/opam/opam.nix b/pkgs/development/tools/ocaml/opam/opam.nix
> @@ -0,0 +1,147 @@
> +{ stdenv, lib, fetchurl, makeWrapper, getconf,

did you intend to add a file?
