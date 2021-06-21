From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cherrytree: 0.39.4 -> 0.99.37
Date: Mon, 21 Jun 2021 09:58:58 +0000
Message-ID: <126490.rc655240679@nixpkgs.nixlore.dev>
In-Reply-To: <126490.rc650610621@nixpkgs.nixlore.dev>
References: <126490@nixpkgs.nixlore.dev> <126490.rc650610621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126490#discussion_r655240679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gspell/default.nix b/pkgs/development/libraries/gspell/default.nix
> @@ -23,18 +26,24 @@ stdenv.mkDerivation rec {
>      sha256 = "1pdb4gbjrs8mk6r0ipw5vxyvzav1wvkjq46kiq53r3nyznfpdfyw";
>    };
>  
> +  patches = [
> +    ./0001-Darwin-build-fix.patch

At least add a link from where you got the patch incase it ever needs an update.
