From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.dash-to-dock: switch to fork to make it work with GNOME 40
Date: Sun, 22 Aug 2021 16:26:34 +0000
Message-ID: <135293.rc693525490@nixpkgs.nixlore.dev>
In-Reply-To: <135293.patch.1f88a017f223@nixpkgs.nixlore.dev>
References: <135293@nixpkgs.nixlore.dev> <135293.patch.1f88a017f223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135293#discussion_r693525490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/dash-to-dock/default.nix b/pkgs/desktops/gnome/extensions/dash-to-dock/default.nix
> @@ -2,22 +2,25 @@
> [...]
>  , gettext
> +, sassc
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "gnome-shell-extension-dash-to-dock";
> -  version = "69";
> +  version = "70-alpha";

This should use the unstable-XXXX-XX-XX format.
