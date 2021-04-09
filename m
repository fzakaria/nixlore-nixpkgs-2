From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Fri, 09 Apr 2021 11:37:11 +0000
Message-ID: <113244.rc610556220@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.ecec39ed0835@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.ecec39ed0835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r610556220
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/hg.nix b/nixos/modules/services/misc/sourcehut/hg.nix
> @@ -0,0 +1,178 @@
> [...]
> +      '';
> +    };
> +
> +    cloneBundles = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        generate clonebundles (which require more disk space but dramatically speed up cloning large repositories)

```suggestion
        Generate clonebundles (which require more disk space but dramatically speed up cloning large repositories).
```
Nitpicking
