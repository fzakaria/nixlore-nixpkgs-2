From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make epmd optionnal with Pleroma service
Date: Sun, 05 Sep 2021 02:37:04 +0000
Message-ID: <136405.rc702354368@nixpkgs.nixlore.dev>
In-Reply-To: <136405.patch.763de603663b@nixpkgs.nixlore.dev>
References: <136405@nixpkgs.nixlore.dev> <136405.patch.763de603663b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136405#discussion_r702354368
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pleroma.nix b/nixos/modules/services/networking/pleroma.nix
> @@ -6,6 +6,12 @@ in {
> [...]
>        enable = mkEnableOption "pleroma";
>  
> +      epmd = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Whether to enable the clustering daemon service. If unprotected, it can be a security issue.";
> +      };
> +

```suggestion
```
