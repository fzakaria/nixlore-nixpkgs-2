From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add data dir options
Date: Thu, 13 Jul 2023 08:12:08 +0000
Message-ID: <233617.rc1262186644@nixpkgs.nixlore.dev>
In-Reply-To: <233617.patch.55a0c2ed0954@nixpkgs.nixlore.dev>
References: <233617@nixpkgs.nixlore.dev> <233617.patch.55a0c2ed0954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233617#discussion_r1262186644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -31,6 +31,22 @@ in
> [...]
> +        '';
> +      };
> +
> +      cacheDir = mkOption {
> +        type = types.path;
> +        default = "/var/cache/jellyfin";
> +        description = lib.mdDoc ''
> +          Jellyfin cache data directory.

The service name is duplicated with the path and the description is rather none descriptive.
