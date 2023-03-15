From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: change `acmeCA` default to `null`, omit empty `bind` directive
Date: Wed, 15 Mar 2023 09:34:40 +0000
Message-ID: <219791.rc1136771509@nixpkgs.nixlore.dev>
In-Reply-To: <219791.patch.93b9fc8ac0ec@nixpkgs.nixlore.dev>
References: <219791@nixpkgs.nixlore.dev> <219791.patch.93b9fc8ac0ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219791#discussion_r1136771509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -245,15 +245,22 @@ in
> [...]
>          The URL to the ACME CA's directory. It is strongly recommended to set
> -        this to Let's Encrypt's staging endpoint for testing or development.
> +        this to Let's Encrypt's [staging endpoint](https://letsencrypt.org/docs/staging-environment/)
> +        for testing or development.
>  
> -        Set it to `null` if you want to write a more
> -        fine-grained configuration manually.
> +        Special value `null` should be prefered for production setups,

```suggestion
        A value `null` should be prefered for production setups,
```
