From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Thu, 02 Jul 2020 15:35:20 +0000
Message-ID: <90430.rc449093398@nixpkgs.nixlore.dev>
In-Reply-To: <90430.rc441957591@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.rc441957591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r449093398
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/byobu/default.nix b/pkgs/tools/misc/byobu/default.nix
> @@ -1,5 +1,8 @@
> -{ stdenv, fetchurl, python3, perl, textual-window-manager }:
> +{ stdenv, fetchurl, python3, perl, textual-window-manager, screen, newt, makeWrapper }:
>  
> +let
> +  newtPythonLib = "${newt}/lib/python3/site-packages";
> +in

`${python.sitePackages}`
