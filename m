From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: Add AppArmor support
Date: Mon, 09 Nov 2020 10:36:44 +0000
Message-ID: <102537.rc519708325@nixpkgs.nixlore.dev>
In-Reply-To: <102537.rc519516139@nixpkgs.nixlore.dev>
References: <102537@nixpkgs.nixlore.dev> <102537.rc519516139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102537#discussion_r519708325
X-GitHub-Login: dasJ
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

Good point, I'll rebase this later
