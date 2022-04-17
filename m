From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radarr: allow overriding package in module
Date: Sun, 17 Apr 2022 10:12:42 +0000
Message-ID: <168141.rc851733977@nixpkgs.nixlore.dev>
In-Reply-To: <168141.rc851679836@nixpkgs.nixlore.dev>
References: <168141@nixpkgs.nixlore.dev> <168141.rc851679836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168141#discussion_r851733977
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radarr.nix b/nixos/modules/services/misc/radarr.nix
> @@ -11,6 +11,15 @@ in
> [...]
>        enable = mkEnableOption "Radarr";
>  
> +      package = mkOption {
> +        description = "Radarr package to use";
> +        default = pkgs.radarr;
> +        defaultText = literalExpression ''
> +          pkgs.radarr
> +        '';

applied in 42adaed31776b6fbddd2a162689e455d09a455a6
