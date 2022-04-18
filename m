From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radarr: allow overriding package in module
Date: Mon, 18 Apr 2022 10:45:47 +0000
Message-ID: <168141.rc852036824@nixpkgs.nixlore.dev>
In-Reply-To: <168141.rc851812103@nixpkgs.nixlore.dev>
References: <168141@nixpkgs.nixlore.dev> <168141.rc851812103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168141#discussion_r852036824
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radarr.nix b/nixos/modules/services/misc/radarr.nix
> @@ -11,6 +11,13 @@ in
>      services.radarr = {
>        enable = mkEnableOption "Radarr";
>  
> +      package = mkOption {
> +        description = "Radarr package to use";
> +        default = pkgs.radarr;

applied in https://github.com/NixOS/nixpkgs/pull/168141/commits/0c0be749646ce642bf50acfee75a484996556c0e
