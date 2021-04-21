From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 09:35:02 +0000
Message-ID: <120009.rc617360665@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.cdc750d79733@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.cdc750d79733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617360665
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8658,6 +8700,12 @@ in {
>  
>    txtorcon = callPackage ../development/python-modules/txtorcon { };
>  
> +  typecode = callPackage ../development/python-modules/typecode { };
> +
> +  typecode-libmagic = callPackage ../development/python-modules/typecode/libmagic.nix {
> +    inherit (pkgs) file zlib;

... and here
