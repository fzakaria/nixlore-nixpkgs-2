From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xdg-utils,nixos/xdg/portal: implement workaround for opening programs from FHS envs or wrappers reliably
Date: Sat, 29 Oct 2022 15:14:39 +0000
Message-ID: <197118.rc1008715697@nixpkgs.nixlore.dev>
In-Reply-To: <197118.rc1008707635@nixpkgs.nixlore.dev>
References: <197118@nixpkgs.nixlore.dev> <197118.rc1008707635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197118#discussion_r1008715697
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portal.nix b/nixos/modules/config/xdg/portal.nix
> @@ -61,6 +61,17 @@ in
> [...]
>        '';
>      };
> +
> +    xdgOpenUsePortal = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = lib.mdDoc ''
> +        Sets environment variable `XDG_OPEN_USE_PORTAL` to `1`

I'll add the NIXOS prefix, when/if the upstream PR gets merged without a prefix we can update the module.
