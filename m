From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpgf: 6.14.12 -> 7.21.2
Date: Sat, 23 Jan 2021 12:21:37 +0000
Message-ID: <110551.rc563146401@nixpkgs.nixlore.dev>
In-Reply-To: <110551.patch.f7989948f9ca@nixpkgs.nixlore.dev>
References: <110551@nixpkgs.nixlore.dev> <110551.patch.f7989948f9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110551#discussion_r563146401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpgf/default.nix b/pkgs/development/libraries/libpgf/default.nix
> @@ -1,24 +1,20 @@
> [...]
> -in
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {
>    pname = "libpgf";
> -  inherit version;
> +  version = "7.21.2";
>  
>    src = fetchurl {

Maybe we want to use fetchzip which auto extracts.
