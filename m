From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Fri, 08 Jan 2021 14:58:50 +0000
Message-ID: <105877.rc553992558@nixpkgs.nixlore.dev>
In-Reply-To: <105877.rc553783015@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.rc553783015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r553992558
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -5,57 +5,77 @@
>  # - The exact version can be specified through the `version` argument to
>  #   the derivation; it defaults to the latest stable version.
>  
> -{ stdenv, fetchFromGitHub, writeText, pkgconfig, gnumake42
> -, ocamlPackages, ncurses
> +{ stdenv, fetchzip, writeText, pkgconfig, gnumake42
> +, customOcamlPackages ? null

Will fix
