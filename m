From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option to set fastcgi timeout
Date: Wed, 03 Aug 2022 17:05:59 +0000
Message-ID: <184643.rc936938916@nixpkgs.nixlore.dev>
In-Reply-To: <184643.rc936911964@nixpkgs.nixlore.dev>
References: <184643@nixpkgs.nixlore.dev> <184643.rc936911964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184643#discussion_r936938916
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -254,6 +254,14 @@ in {
>        '';
>      };
>  
> +    fastcgiTimeout = mkOption {
> +      type = types.int;
> +      default = 120;
> +      description = ''

but, there's no docbook in it?
