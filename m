From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nixos-generate-config: add networkmanager to template
Date: Fri, 19 Nov 2021 23:29:52 +0000
Message-ID: <146642.rc753590340@nixpkgs.nixlore.dev>
In-Reply-To: <146642.patch.b4adac9ba985@nixpkgs.nixlore.dev>
References: <146642@nixpkgs.nixlore.dev> <146642.patch.b4adac9ba985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146642#discussion_r753590340
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -134,6 +134,7 @@ in
>        $bootLoaderConfig
>          # networking.hostName = "nixos"; # Define your hostname.
>          # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
> +        # networking.networkmanager.enable = true;  # Easiest to use and most distros use this by default.

Maybe it could be made more clear that `networking.wireless.enable` and `networking.networkmanager.enable` are mutually exclusive?
