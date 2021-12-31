From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Speedcrunch fixups
Date: Fri, 31 Dec 2021 09:06:11 +0000
Message-ID: <152605.rc776960386@nixpkgs.nixlore.dev>
In-Reply-To: <152605.rc776836600@nixpkgs.nixlore.dev>
References: <152605@nixpkgs.nixlore.dev> <152605.rc776836600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152605#discussion_r776960386
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/speedcrunch/default.nix b/pkgs/applications/science/math/speedcrunch/default.nix
> @@ -19,6 +19,14 @@ mkDerivation rec {
>      cd src
>    '';
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "breeze-colorschemes.patch";

Bumping the whole thing to unstable seems sensible to me.
