From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] nixos/plymouth: breeze-plymouth -> plasma5.breeze-plymouth
Date: Sun, 14 Mar 2021 22:15:34 +0000
Message-ID: <116351.rc593969590@nixpkgs.nixlore.dev>
In-Reply-To: <116351.patch.c61fabc8b3b6@nixpkgs.nixlore.dev>
References: <116351@nixpkgs.nixlore.dev> <116351.patch.c61fabc8b3b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116351#discussion_r593969590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -9,7 +9,7 @@ let
>  
>    cfg = config.boot.plymouth;
>  
> -  nixosBreezePlymouth = pkgs.breeze-plymouth.override {
> +  nixosBreezePlymouth = pkgs.plasma5.breeze-plymouth.override {

Didn't test this on 20.09 but on unstable this needs to be plasma5Packages.breeze-plymouth.
