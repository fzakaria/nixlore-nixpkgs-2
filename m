From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add option failDelay
Date: Wed, 17 Aug 2022 14:14:23 +0000
Message-ID: <186628.rc947994104@nixpkgs.nixlore.dev>
In-Reply-To: <186628.rc947905047@nixpkgs.nixlore.dev>
References: <186628@nixpkgs.nixlore.dev> <186628.rc947905047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186628#discussion_r947994104
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -383,6 +383,24 @@ let
> [...]
>        };
>  
> +      failDelay = {
> +        enable = mkOption {
> +          type = types.bool;
> +          default = false;
> +          description = lib.mdDoc ''
> +            If enabled, this will Replaces the `FAIL_DELAY' setting from login.defs.

Ohh that is the new markdown stuff. I will suggest something else.
