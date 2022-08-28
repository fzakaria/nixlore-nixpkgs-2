From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: additional config options
Date: Sun, 28 Aug 2022 21:14:32 +0000
Message-ID: <188273.rc956782695@nixpkgs.nixlore.dev>
In-Reply-To: <188273.patch.849c40b5f507@nixpkgs.nixlore.dev>
References: <188273@nixpkgs.nixlore.dev> <188273.patch.849c40b5f507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188273#discussion_r956782695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -35,6 +35,38 @@ in
> [...]
> +
> +      gcodeFolder = mkOption {
> +        type = types.nullOr types.path;
> +        default = "/var/lib/klipper/gcodes";
> +        description = lib.mdDoc ''
> +          Path to Klipper GCode folder. It will be created if one doesn't exist.
> +        '';
> +      };

I would combine this into mutableConfigPath and make it a directory.
