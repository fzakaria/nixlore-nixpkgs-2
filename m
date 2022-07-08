From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] go_1_18: Use apple_sdk_11_0.callPackage
Date: Fri, 08 Jul 2022 12:08:58 +0000
Message-ID: <180704.rc916754968@nixpkgs.nixlore.dev>
In-Reply-To: <180704.patch.69b4db61ed66@nixpkgs.nixlore.dev>
References: <180704@nixpkgs.nixlore.dev> <180704.patch.69b4db61ed66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180704#discussion_r916754968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21753,20 +21700,20 @@ with pkgs;
> [...]
> -  buildGoPackage = buildGo117Package;
> +  buildGoPackage = buildGo118Package;
>  
>    buildGo117Module = callPackage ../development/go-modules/generic {
>      go = buildPackages.go_1_17;
>    };
> -  buildGo118Module = callPackage ../development/go-modules/generic {
> +  buildGo118Module = darwin.apple_sdk_11_0.callPackage ../development/go-modules/generic {

or here
