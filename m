From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 26 Apr 2022 11:41:03 +0000
Message-ID: <161788.rc858611448@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.89096bcce0e9@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.89096bcce0e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r858611448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma5.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma5.nix
> @@ -0,0 +1,51 @@
> +# This module defines a NixOS installation CD that contains X11 and
> +# Plasma 5.
> +
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +

Is lib even used here?
