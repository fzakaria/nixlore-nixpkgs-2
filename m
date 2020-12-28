From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] consul: rewrite nixos module
Date: Mon, 28 Dec 2020 14:58:30 +0000
Message-ID: <107798.rc549376927@nixpkgs.nixlore.dev>
In-Reply-To: <107798.patch.f84c234a4f32@nixpkgs.nixlore.dev>
References: <107798@nixpkgs.nixlore.dev> <107798.patch.f84c234a4f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107798#discussion_r549376927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
> @@ -61,31 +41,27 @@ in
> [...]
> -          type = types.nullOr types.str;
> -          default = null;
> -          description = ''
> -            The name of the interface to pull the advertise_addr from.
> -          '';
> -        };
> +      settings = mkOption {
> +        type = format.type;

```
undefined variable 'format' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-1/nixos/modules/services/networking/consul.nix:45:16
```
