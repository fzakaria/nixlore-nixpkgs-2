From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Speedcrunch fixups
Date: Thu, 30 Dec 2021 18:56:34 +0000
Message-ID: <152605.rc776836600@nixpkgs.nixlore.dev>
In-Reply-To: <152605.patch.e3d982dfee3b@nixpkgs.nixlore.dev>
References: <152605@nixpkgs.nixlore.dev> <152605.patch.e3d982dfee3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152605#discussion_r776836600
X-GitHub-Login: gebner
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

Can you put in a comment what this fix is for?

The 0.12 release is from 2016, but speedcrunch is being actively developed.  I think we should just switch to the git version.
