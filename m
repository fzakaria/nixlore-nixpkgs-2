From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pygame: fix build by pinning SDL2 to 2.24.2
Date: Wed, 01 Mar 2023 10:44:52 +0000
Message-ID: <218824.rc1121506759@nixpkgs.nixlore.dev>
In-Reply-To: <218824.patch.9550048bffe9@nixpkgs.nixlore.dev>
References: <218824@nixpkgs.nixlore.dev> <218824.patch.9550048bffe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218824#discussion_r1121506759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8123,6 +8123,7 @@ self: super: with self; {
>  
>    pygame = callPackage ../development/python-modules/pygame {
>      inherit (pkgs.darwin.apple_sdk.frameworks) AppKit;
> +    SDL2 = pkgs.SDL2_2_24;
>      SDL2_image = pkgs.SDL2_image_2_0_5;

Same with SDL2_image here
