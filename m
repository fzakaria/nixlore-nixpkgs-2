From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Thu, 03 Mar 2022 02:38:10 +0000
Message-ID: <161788.rc818266423@nixpkgs.nixlore.dev>
In-Reply-To: <161788.rc815825918@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.rc815825918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r818266423
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-base.nix
> @@ -0,0 +1,66 @@
> [...]
> +    pkgs.glxinfo
> +    # Calamares for graphical installation
> +    pkgs.libsForQt5.kpmcore
> +    pkgs.calamares-nixos
> +    calamares-nixos-autostart
> +    pkgs.calamares-nixos-extensions
> +  ];
> +

Removed this file, but also removed bvi and joe from [installation-cd-graphical-base.nix](https://github.com/vlinkz/nixpkgs/blob/calamares-nixos/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix). I left glxinfo since it might be useful to test graphics drivers and such?
