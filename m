From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: init
Date: Fri, 30 Apr 2021 18:01:59 +0000
Message-ID: <120568.rc624065863@nixpkgs.nixlore.dev>
In-Reply-To: <120568.patch.a2e0d1c81b03@nixpkgs.nixlore.dev>
References: <120568@nixpkgs.nixlore.dev> <120568.patch.a2e0d1c81b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120568#discussion_r624065863
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -0,0 +1,78 @@
> [...]
> +  options.services.adguardhome = with types; {
> +    enable = mkEnableOption "AdGuard Home network-wide ad blocker";
> +
> +    host = mkOption {
> +      default = "0.0.0.0";
> +      type = str;
> +      description = ''
> +        Host address to bind HTTP server on.

```suggestion
        Host address to bind HTTP server to.
```
