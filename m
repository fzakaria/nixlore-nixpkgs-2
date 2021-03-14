From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] nixos/plymouth: breeze-plymouth -> plasma5.breeze-plymouth
Date: Sun, 14 Mar 2021 22:35:19 +0000
Message-ID: <116351.rc593972292@nixpkgs.nixlore.dev>
In-Reply-To: <116351.rc593969590@nixpkgs.nixlore.dev>
References: <116351@nixpkgs.nixlore.dev> <116351.rc593969590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116351#discussion_r593972292
X-GitHub-Login: samuelgrf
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

The packages from `plasma5` were moved to `plasma5Packages` in this commit: https://github.com/NixOS/nixpkgs/commit/b209617ff0a8f26ea1d1fe3716a7fa717a50dd95.

I've built NixOS 20.09 with this PR and plasma enabled and can confirm it works.
