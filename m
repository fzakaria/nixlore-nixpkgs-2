From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/syncplay: add saltFile and extraArgs option
Date: Wed, 10 May 2023 17:21:33 +0000
Message-ID: <220096.rc1190204454@nixpkgs.nixlore.dev>
In-Reply-To: <220096.patch.fd671b1d1302@nixpkgs.nixlore.dev>
References: <220096@nixpkgs.nixlore.dev> <220096.patch.fd671b1d1302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220096#discussion_r1190204454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
> @@ -46,6 +62,14 @@ in
> [...]
> +        description = lib.mdDoc ''
> +          Additional arguments to be passed to the service.
> +        '';
> +      };
> +
>        user = mkOption {
>          type = types.str;
>          default = "nobody";

Nothing should run under nobody user and nogroup group
