From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] houdini: improve packaging
Date: Wed, 06 Dec 2023 14:25:42 +0000
Message-ID: <256685.rc1417410663@nixpkgs.nixlore.dev>
In-Reply-To: <256685.rc1416552093@nixpkgs.nixlore.dev>
References: <256685@nixpkgs.nixlore.dev> <256685.rc1416552093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256685#discussion_r1417410663
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/houdini/runtime.nix b/pkgs/applications/misc/houdini/runtime.nix
> @@ -1,40 +1,13 @@
> [...]
> +{ lib, stdenv, requireFile, callPackage}:
>  
>  let
>    license_dir = "~/.config/houdini";
>  in
> -stdenv.mkDerivation rec {
> +callPackage ./runtime-build.nix rec {
>    version = "19.5.569";

and done
