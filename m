From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option to set fastcgi timeout
Date: Wed, 03 Aug 2022 16:35:51 +0000
Message-ID: <184643.rc936911964@nixpkgs.nixlore.dev>
In-Reply-To: <184643.patch.d93bff7cd2da@nixpkgs.nixlore.dev>
References: <184643@nixpkgs.nixlore.dev> <184643.patch.d93bff7cd2da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184643#discussion_r936911964
X-GitHub-Login: pennae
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

```suggestion
      description = mdDoc ''
```
writing new module documentation as docbook is discouraged.
