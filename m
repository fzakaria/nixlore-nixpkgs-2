From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Fri, 09 Oct 2020 16:06:56 +0000
Message-ID: <100057.rc502532348@nixpkgs.nixlore.dev>
In-Reply-To: <100057.patch.949363932fd1@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev> <100057.patch.949363932fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#discussion_r502532348
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -298,21 +291,21 @@ in
> [...]
>          # Optional hardware support features
> -        ++ lib.optionals config.hardware.bluetooth.enable [ bluedevil bluez-qt pkgs.openobex pkgs.obexftp ]
> +        ++ lib.optionals config.hardware.bluetooth.enable [ bluedevil bluez-qt openobex obexftp ]
>          ++ lib.optional config.networking.networkmanager.enable plasma-nm
>          ++ lib.optional config.hardware.pulseaudio.enable plasma-pa
>          ++ lib.optional config.powerManagement.enable powerdevil
> -        ++ lib.optional config.services.colord.enable pkgs.colord-kde
> +        ++ lib.optional config.services.colord.enable colord-kde

https://github.com/NixOS/nixpkgs/pull/100057/files#r502532070
