From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add gnome theme for qt6
Date: Sat, 17 Sep 2022 00:19:09 +0000
Message-ID: <182580.rc973513711@nixpkgs.nixlore.dev>
In-Reply-To: <182580.patch.a2e21c76c7d3@nixpkgs.nixlore.dev>
References: <182580@nixpkgs.nixlore.dev> <182580.patch.a2e21c76c7d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182580#discussion_r973513711
X-GitHub-Login: ilkecan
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

I am not sure if this is the right thing to do as this module seems to be specific to Qt5 theming.
