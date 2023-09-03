From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/budgie: Use Network Manager Applet indicator, budgie.budgie-gsettings-overrides: Update defaults
Date: Sun, 03 Sep 2023 23:36:52 +0000
Message-ID: <252986.rc1314334369@nixpkgs.nixlore.dev>
In-Reply-To: <252986.rc1314262067@nixpkgs.nixlore.dev>
References: <252986@nixpkgs.nixlore.dev> <252986.rc1314262067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252986#discussion_r1314334369
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix b/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix
> @@ -31,9 +31,15 @@ let
> [...]
> +    tap-to-click=true
> +
>      [org.gnome.desktop.wm.preferences:Budgie]
>      titlebar-font="Noto Sans Bold 10"
>  
> +    [org.gnome.mutter:Budgie]
> +    edge-tiling=true
> +

I did the change on my laptop but forgot to check if it worked on the VM :facepalm:
