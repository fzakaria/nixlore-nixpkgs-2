From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polar-bookshelf: 1.13.10 -> 2.0.42
Date: Tue, 20 Oct 2020 05:05:39 +0000
Message-ID: <101113.rc508211660@nixpkgs.nixlore.dev>
In-Reply-To: <101113.rc508207512@nixpkgs.nixlore.dev>
References: <101113@nixpkgs.nixlore.dev> <101113.rc508207512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101113#discussion_r508211660
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polar-bookshelf/default.nix b/pkgs/applications/misc/polar-bookshelf/default.nix
> @@ -10,12 +10,12 @@
> [...]
> +  version = "2.0.42";
>  
>    # fetching a .deb because there's no easy way to package this Electron app
>    src = fetchurl {
> -    url = "https://github.com/burtonator/polar-bookshelf/releases/download/v${version}/polar-bookshelf-${version}-amd64.deb";
> -    sha256 = "1bxcyf6n2m5x1z8ic6kzskinyyc6lh6nj0bycbwc524n6ms5j99p";
> +    url = "https://github.com/burtonator/polar-bookshelf/releases/download/v${version}/polar-desktop-app-${version}-amd64.deb";
> +    sha256 = "sha256-JyO71wyE6b0iHAYs/6/WbG+OdUVUUPpJla+ZUzg0Gng=";

thanks
