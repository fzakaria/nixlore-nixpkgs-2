From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 26 Apr 2022 12:50:55 +0000
Message-ID: <161788.rc858674073@nixpkgs.nixlore.dev>
In-Reply-To: <161788.rc858611448@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.rc858611448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r858674073
X-GitHub-Login: vlinkz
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

Nope
