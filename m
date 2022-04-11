From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xserver exclude packages
Date: Mon, 11 Apr 2022 08:53:01 +0000
Message-ID: <168194.rc847093378@nixpkgs.nixlore.dev>
In-Reply-To: <168194.rc846900884@nixpkgs.nixlore.dev>
References: <168194@nixpkgs.nixlore.dev> <168194.rc846900884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168194#discussion_r847093378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -655,7 +662,7 @@ in
>            ${cfgPath}.source = xorg.xf86inputevdev.out + "/share" + cfgPath;
>          });
>  
> -    environment.systemPackages =
> +    environment.systemPackages = pkgs.gnome.removePackagesByName

I moved it to nixos/utils for now.
