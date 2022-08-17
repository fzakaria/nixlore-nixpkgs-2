From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add option failDelay
Date: Wed, 17 Aug 2022 13:04:54 +0000
Message-ID: <186628.rc947905566@nixpkgs.nixlore.dev>
In-Reply-To: <186628.patch.ab0ae8f5e11b@nixpkgs.nixlore.dev>
References: <186628@nixpkgs.nixlore.dev> <186628.patch.ab0ae8f5e11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186628#discussion_r947905566
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -383,6 +383,24 @@ let
> [...]
> +            '';
> +        };
> +
> +        delay = mkOption {
> +          default = "3000000";
> +          type = types.str;
> +          example = "1000000";
> +          description = lib.mdDoc "The delay time(in microseconds) on failure.";

```suggestion
          description = lib.mdDoc "The delay time (in microseconds) on failure.";
```
