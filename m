From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waybar: use upstream service file
Date: Wed, 26 Jun 2024 14:18:20 +0000
Message-ID: <242728.rc1654965896@nixpkgs.nixlore.dev>
In-Reply-To: <242728.patch.ba0f895f6605@nixpkgs.nixlore.dev>
References: <242728@nixpkgs.nixlore.dev> <242728.patch.ba0f895f6605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242728#discussion_r1654965896
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
> @@ -153,6 +155,7 @@ stdenv.mkDerivation (finalAttrs: {
>        "cava" = cavaSupport;
>        "dbusmenu-gtk" = traySupport;
>        "jack" = jackSupport;
> +      "libevdev" = evdevSupport;

this is already in the derivation... conflict resolution issue / rebase needed? https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/wa/waybar/package.nix#L156
