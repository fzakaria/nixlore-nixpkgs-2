From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: replace deprecated variables
Date: Fri, 04 Jun 2021 21:28:28 +0000
Message-ID: <123834.rc645865916@nixpkgs.nixlore.dev>
In-Reply-To: <123834.rc637172312@nixpkgs.nixlore.dev>
References: <123834@nixpkgs.nixlore.dev> <123834.rc637172312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123834#discussion_r645865916
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
> @@ -90,11 +102,9 @@ in
> [...]
>          MINIO_REGION = "${cfg.region}";
>          MINIO_BROWSER = "${if cfg.browser then "on" else "off"}";
> -      } // optionalAttrs (cfg.accessKey != "") {
> -        MINIO_ACCESS_KEY = "${cfg.accessKey}";
> -      } // optionalAttrs (cfg.secretKey != "") {
> -        MINIO_SECRET_KEY = "${cfg.secretKey}";
> -      };
> +        MINIO_ROOT_USER = "${cfg.rootUser}";

No longer relevant
