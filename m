From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Thu, 01 Apr 2021 17:45:06 +0000
Message-ID: <116074.rc605837362@nixpkgs.nixlore.dev>
In-Reply-To: <116074.patch.642854055c43@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev> <116074.patch.642854055c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#discussion_r605837362
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
> @@ -0,0 +1,1079 @@
> [...]
> +        description = ''
> +          The discourse package to use.
> +        '';
> +      };
> +
> +      hostname = lib.mkOption {
> +        type = lib.types.str;
> +        default = config.networking.hostName;

```suggestion
        default = config.networking.fqdn;
        defaultText = "config.networking.fqdn";
```
