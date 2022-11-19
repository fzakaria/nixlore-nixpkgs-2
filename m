From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Asphyxia core: init at 1.40d
Date: Sat, 19 Nov 2022 00:13:37 +0000
Message-ID: <201579.rc1026988369@nixpkgs.nixlore.dev>
In-Reply-To: <201579.patch.e5228a210cf0@nixpkgs.nixlore.dev>
References: <201579@nixpkgs.nixlore.dev> <201579.patch.e5228a210cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201579#discussion_r1026988369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asphyxia-core.nix b/nixos/modules/services/games/asphyxia-core.nix
> @@ -0,0 +1,158 @@
> [...]
> +    services.asphyxia-core = {
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc ''
> +          If enabled, starts an Asphyxia-core server.
> +        '';
> +      };

Please use mkEnableOption
