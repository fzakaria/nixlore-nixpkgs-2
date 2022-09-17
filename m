From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add gnome theme for qt6
Date: Sat, 17 Sep 2022 02:22:13 +0000
Message-ID: <182580.rc973527863@nixpkgs.nixlore.dev>
In-Reply-To: <182580.rc973513711@nixpkgs.nixlore.dev>
References: <182580@nixpkgs.nixlore.dev> <182580.rc973513711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182580#discussion_r973527863
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/qt5.nix b/nixos/modules/config/qt5.nix
> @@ -12,7 +12,13 @@ let
> [...]
>  
> -  packages = if isQGnome then [ pkgs.qgnomeplatform pkgs.adwaita-qt ]
> +  packages =
> +    if isQGnome then [
> +      pkgs.qgnomeplatform
> +      pkgs.adwaita-qt
> +      pkgs.qgnomeplatform-qt6
> +      pkgs.adwaita-qt6

Then maybe rename the module to qt. QT4 apps are removing. I thought most users want to theme all qt apps.
