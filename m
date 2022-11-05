From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixman: 0.38.4 -> 0.42.2
Date: Sat, 05 Nov 2022 15:40:33 +0000
Message-ID: <199675.rc1014651129@nixpkgs.nixlore.dev>
In-Reply-To: <199675.patch.3d459ebf0191@nixpkgs.nixlore.dev>
References: <199675@nixpkgs.nixlore.dev> <199675.patch.3d459ebf0191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199675#discussion_r1014651129
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pixman/default.nix b/pkgs/development/libraries/pixman/default.nix
> @@ -2,11 +2,14 @@
> [...]
> +  version = "0.42.2";
>  
>    src = fetchurl {
> -    url = "mirror://xorg/individual/lib/${pname}-${version}.tar.bz2";
> -    sha256 = "0l0m48lnmdlmnaxn2021qi5cj366d9fzfjxkqgcj9bs14pxbgaw4";
> +    urls = [
> +      "mirror://xorg/individual/lib/${pname}-${version}.tar.bz2"
> +      "https://cairographics.org/releases/${pname}-${version}.tar.gz"

Wait, don't tell me that `.tar.gz` has the same hash as `.tar.bz2`!
