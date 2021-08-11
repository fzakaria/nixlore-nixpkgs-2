From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] digibyte: 7.17.2 -> 7.17.3
Date: Wed, 11 Aug 2021 13:41:03 +0000
Message-ID: <131007.rc686842484@nixpkgs.nixlore.dev>
In-Reply-To: <131007.patch.3de7ea7f1bb8@nixpkgs.nixlore.dev>
References: <131007@nixpkgs.nixlore.dev> <131007.patch.3de7ea7f1bb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131007#discussion_r686842484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28545,8 +28545,8 @@ in
>  
>    dero = callPackage ../applications/blockchains/dero.nix { boost = boost165; };
>  
> -  digibyte = libsForQt514.callPackage ../applications/blockchains/digibyte.nix { withGui = true; };
> -  digibyted = callPackage ../applications/blockchains/digibyte.nix { withGui = false; };
> +  digibyte  = libsForQt514.callPackage ../applications/blockchains/digibyte.nix { withGui = true; };

Can we update this?
