From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome: be pipewire by default
Date: Wed, 09 Mar 2022 12:29:41 +0000
Message-ID: <163075.rc822598479@nixpkgs.nixlore.dev>
In-Reply-To: <163075.patch.37112c799d3b@nixpkgs.nixlore.dev>
References: <163075@nixpkgs.nixlore.dev> <163075.patch.37112c799d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163075#discussion_r822598479
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -351,7 +351,7 @@ in
>  
>      (mkIf serviceCfg.core-os-services.enable {
>        hardware.bluetooth.enable = mkDefault true;
> -      hardware.pulseaudio.enable = mkDefault true;
> +      hardware.pulseaudio.enable = mkDefault false; # be pipewire by default

Why not just remove this?
