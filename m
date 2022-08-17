From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add option failDelay
Date: Wed, 17 Aug 2022 14:17:16 +0000
Message-ID: <186628.rc947998166@nixpkgs.nixlore.dev>
In-Reply-To: <186628.patch.ab0ae8f5e11b@nixpkgs.nixlore.dev>
References: <186628@nixpkgs.nixlore.dev> <186628.patch.ab0ae8f5e11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186628#discussion_r947998166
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
> +            If enabled, this will replace the <literal>FAIL_DELAY</literal> setting from <literal>login.defs</literal>.

```suggestion
            If enabled, this will replace the `FAIL_DELAY` setting from `login.defs`.
```
That should work now.
