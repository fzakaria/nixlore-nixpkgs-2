From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jupyter: add env kernel option
Date: Fri, 14 Oct 2022 11:30:01 +0000
Message-ID: <118036.rc995658348@nixpkgs.nixlore.dev>
In-Reply-To: <118036.patch.8eafc61e238d@nixpkgs.nixlore.dev>
References: <118036@nixpkgs.nixlore.dev> <118036.patch.8eafc61e238d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118036#discussion_r995658348
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyter/kernel-options.nix b/nixos/modules/services/development/jupyter/kernel-options.nix
> @@ -40,6 +40,17 @@ with lib;
> [...]
>  
> +    env = mkOption {
> +      type = types.attrsOf types.str;
> +      default = {};
> +      example = {
> +        OMP_NUM_THREADS = "1";
> +      };
> +      description = ''

```suggestion
      description = lib.mdDoc ''
```
