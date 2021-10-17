From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: add extraFlags configuration option
Date: Sun, 17 Oct 2021 22:04:04 +0000
Message-ID: <141869.rc730483517@nixpkgs.nixlore.dev>
In-Reply-To: <141869.rc730410349@nixpkgs.nixlore.dev>
References: <141869@nixpkgs.nixlore.dev> <141869.rc730410349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141869#discussion_r730483517
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -125,6 +125,15 @@ in
> [...]
>        };
>  
> +      extraFlags = mkOption {
> +        type = types.listOf types.str;
> +        default = [];
> +        example = [ "--log-debug" ];
> +        description = ''
> +          Extra flags passed to the trasnsmission command in the service definition.

Hah, well spotted.
