From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: Add AppArmor support
Date: Mon, 09 Nov 2020 02:00:04 +0000
Message-ID: <102537.rc519515886@nixpkgs.nixlore.dev>
In-Reply-To: <102537.patch.e5e9887e38da@nixpkgs.nixlore.dev>
References: <102537@nixpkgs.nixlore.dev> <102537.patch.e5e9887e38da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102537#discussion_r519515886
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -51,6 +54,12 @@ in
>          '';
>        };
>  
> +      apparmor = mkOption {
> +        type = types.enum [ true false "required" ];
> +        description = "AppArmor mode for dbus";
> +        default = true;

given that apparmor isn't on default why should this be?
