From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: fetch source code from GitHub
Date: Mon, 16 Dec 2024 12:56:34 +0000
Message-ID: <255970.rc1886775330@nixpkgs.nixlore.dev>
In-Reply-To: <255970.rc1886765498@nixpkgs.nixlore.dev>
References: <255970@nixpkgs.nixlore.dev> <255970.rc1886765498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255970#discussion_r1886775330
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geos/default.nix b/pkgs/development/libraries/geos/default.nix
> @@ -12,9 +12,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  src = fetchurl {
> -    url = "https://download.osgeo.org/geos/geos-${finalAttrs.version}.tar.bz2";
> -    hash = "sha256-R+yD/zNNZyueRCZpXxXabmNoJEIUlx+r84b/jvbfOeQ=";
> +  src = fetchFromGitHub {
> +    owner = "libgeos";
> +    repo = "geos";
> +    rev = "${finalAttrs.version}";

Thanks !
