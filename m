From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fail2ban: update bantime options
Date: Wed, 26 Apr 2023 19:35:13 +0000
Message-ID: <226693.rc1178311809@nixpkgs.nixlore.dev>
In-Reply-To: <226693.rc1178303753@nixpkgs.nixlore.dev>
References: <226693@nixpkgs.nixlore.dev> <226693.rc1178303753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226693#discussion_r1178311809
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -118,68 +118,68 @@ in
> [...]
> -          Allows to use database for searching of previously banned ip's to increase
> -          a default ban time using special formula, default it is banTime * 1, 2, 4, 8, 16, 32...
> +          "bantime.increment" allows to use database for searching of previously banned ip's to increase
> +          a default ban time using special formula, default it is banTime * 1, 2, 4, 8, 16, 32 ...
>          '';
>        };
>  
>        bantime-increment.rndtime = mkOption {

https://github.com/NixOS/nixpkgs/pull/226693#discussion_r1171031885
