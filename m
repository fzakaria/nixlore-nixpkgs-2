From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steam: add extraEnv argument
Date: Thu, 23 Feb 2023 12:21:12 +0000
Message-ID: <213378.rc1115594437@nixpkgs.nixlore.dev>
In-Reply-To: <213378.patch.1f27e0b77a63@nixpkgs.nixlore.dev>
References: <213378@nixpkgs.nixlore.dev> <213378.patch.1f27e0b77a63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213378#discussion_r1115594437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -29,6 +30,23 @@ in {
> [...]
>      };
>  
> +    env = mkOption {
> +      type = types.attrs;
> +      description = mdDoc ''
> +        Environment variables to run Steam with.
> +
> +        Uses `lib.strings.toShellVars` internally; see the documentation for more info.

Can we move this to apply and defaultText to make it obvious what happens?
