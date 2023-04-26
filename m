From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fail2ban: update bantime options
Date: Wed, 26 Apr 2023 19:26:06 +0000
Message-ID: <226693.rc1178303753@nixpkgs.nixlore.dev>
In-Reply-To: <226693.patch.c70dc0596b73@nixpkgs.nixlore.dev>
References: <226693@nixpkgs.nixlore.dev> <226693.patch.c70dc0596b73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226693#discussion_r1178303753
X-GitHub-Login: SuperSandro2000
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

We should adjust the option names, too, shouldn't we?
