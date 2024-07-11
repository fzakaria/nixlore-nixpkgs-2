From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/domoticz: adds automatic firewall rules
Date: Thu, 11 Jul 2024 08:06:04 +0000
Message-ID: <189782.rc1673588306@nixpkgs.nixlore.dev>
In-Reply-To: <189782.patch.93f8c340a47e@nixpkgs.nixlore.dev>
References: <189782@nixpkgs.nixlore.dev> <189782.patch.93f8c340a47e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189782#discussion_r1673588306
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/domoticz.nix b/nixos/modules/services/misc/domoticz.nix
> @@ -26,6 +26,14 @@ in {
>          description = lib.mdDoc "Port to bind to for HTTP, set to 0 to disable HTTP.";
>        };
>  
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc ''

```suggestion
        description = ''
```
