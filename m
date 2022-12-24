From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: add brotli
Date: Sat, 24 Dec 2022 17:30:58 +0000
Message-ID: <207284.rc1056857165@nixpkgs.nixlore.dev>
In-Reply-To: <207284.rc1055826113@nixpkgs.nixlore.dev>
References: <207284@nixpkgs.nixlore.dev> <207284.rc1055826113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207284#discussion_r1056857165
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-R2byAVfMTPDNKS+Av5F/ktHEObJDrDAY3r9rkUDEGn8=";
>    };
>  
> -  propagatedBuildInputs = [ zlib bzip2 libpng ]; # needed when linking against freetype
> +  propagatedBuildInputs = [ zlib bzip2 brotli libpng ]; # needed when linking against freetype

In that case, we would need to introduce a `freetype_brotli` and see all packages that need it. I am also unable to make a decision on this.
