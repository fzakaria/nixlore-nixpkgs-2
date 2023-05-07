From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/harmonia: init service
Date: Sun, 07 May 2023 17:22:14 +0000
Message-ID: <230550.rc1186887352@nixpkgs.nixlore.dev>
In-Reply-To: <230550.patch.76ffeaf06cf5@nixpkgs.nixlore.dev>
References: <230550@nixpkgs.nixlore.dev> <230550.patch.76ffeaf06cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230550#discussion_r1186887352
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/harmonia.nix b/nixos/modules/services/networking/harmonia.nix
> @@ -0,0 +1,104 @@
> [...]
> +        default = null;
> +        description = lib.mdDoc "Path to the signing key to use for signing the cache";
> +      };
> +
> +      settings = lib.mkOption {
> +        type = lib.types.submodule {
> +          freeformType = format.type;
> +        };

```suggestion
        inherit (format) type;
```
