From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add option to remove gnome-panel, auto-generate wmName
Date: Sun, 02 May 2021 20:42:07 +0000
Message-ID: <113957.rc624752268@nixpkgs.nixlore.dev>
In-Reply-To: <113957.rc624472114@nixpkgs.nixlore.dev>
References: <113957@nixpkgs.nixlore.dev> <113957.rc624472114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113957#discussion_r624752268
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -177,6 +178,8 @@ in
>                  description = "The executable of the window manager to use.";
>                  example = "\${pkgs.haskellPackages.xmonad}/bin/xmonad";
>                };
> +
> +              enableGnomePanel = mkEnableOption "the GNOME panel in this session";

Done.
