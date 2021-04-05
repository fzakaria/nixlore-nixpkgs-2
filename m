From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Mon, 05 Apr 2021 20:28:00 +0000
Message-ID: <115339.rc607313939@nixpkgs.nixlore.dev>
In-Reply-To: <115339.rc607284474@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev> <115339.rc607284474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#discussion_r607313939
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
> @@ -1,24 +1,35 @@
> -{ lib, stdenv, fetchurl, perl, perlPackages, makeWrapper, nettools, java, polyml, z3, rlwrap }:
> +{ lib, stdenv, fetchurl, callPackage, runCommand, coreutils, perl, perlPackages
> +, makeWrapper, nettools, java, polyml, z3, rlwrap, naproche }:

Both `perlPackages` and `makeWrapper` are used here:

https://github.com/NixOS/nixpkgs/blob/c50f25092c20b7f8ae6bebd21d931963b5fc5b1f/pkgs/applications/science/logic/isabelle/default.nix#L96
