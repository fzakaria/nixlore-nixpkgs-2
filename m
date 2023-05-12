From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nitter: update module options
Date: Fri, 12 May 2023 17:21:06 +0000
Message-ID: <226116.rc1192626771@nixpkgs.nixlore.dev>
In-Reply-To: <226116.patch.1ab4e66b7918@nixpkgs.nixlore.dev>
References: <226116@nixpkgs.nixlore.dev> <226116.patch.1ab4e66b7918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226116#discussion_r1192626771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nitter.nix b/nixos/modules/services/misc/nitter.nix
> @@ -155,6 +160,30 @@ in
> [...]
> +        enableDebug = mkOption {
> +          type = types.bool;
> +          default = false;
> +          description = lib.mdDoc "Enable request logs and debug endpoints.";
> +        };
> +
> +        proxy = mkOption {
> +          type = types.str;

```suggestion
          type = types.nullOr types.str;
```
