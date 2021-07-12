From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gnome: Add appstream refresh so new apps are picked up
Date: Mon, 12 Jul 2021 01:54:13 +0000
Message-ID: <129907.rc667577131@nixpkgs.nixlore.dev>
In-Reply-To: <129907.patch.f379c57a5ce0@nixpkgs.nixlore.dev>
References: <129907@nixpkgs.nixlore.dev> <129907.patch.f379c57a5ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129907#discussion_r667577131
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -314,8 +314,13 @@ in
>        # Override GSettings schemas
>        environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR = "${nixos-gsettings-desktop-schemas}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";
>  
> -       # If gnome is installed, build vim for gtk3 too.
> +      # If gnome is installed, build vim for gtk3 too.
>        nixpkgs.config.vim.gui = "gtk3";
> +

```suggestion

```
