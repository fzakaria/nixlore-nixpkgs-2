From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Fri, 09 Oct 2020 16:08:02 +0000
Message-ID: <100057.rc502532951@nixpkgs.nixlore.dev>
In-Reply-To: <100057.patch.949363932fd1@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev> <100057.patch.949363932fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#discussion_r502532951
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -7,9 +7,7 @@ let
>    xcfg = config.services.xserver;
>    cfg = xcfg.desktopManager.plasma5;
>  
> -  inherit (pkgs) kdeApplications kdeFrameworks plasma5;
> -  libsForQt5 = pkgs.libsForQt514;
> -  qt5 = pkgs.qt514;
> +  inherit (pkgs) kdeApplications plasma5 libsForQt5 qt5;

this being qt514 is intentional. guessing rebase artifact
