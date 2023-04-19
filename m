From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fail2ban: update bantime options
Date: Wed, 19 Apr 2023 13:23:35 +0000
Message-ID: <226693.rc1171336715@nixpkgs.nixlore.dev>
In-Reply-To: <226693.rc1171023116@nixpkgs.nixlore.dev>
References: <226693@nixpkgs.nixlore.dev> <226693.rc1171023116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226693#discussion_r1171336715
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -107,72 +107,72 @@ in
> [...]
> +          "bantime.maxtime" is the max number of seconds using the ban time can reach (don't grows further)
>          '';
>        };
>  
> -      bantime-increment.factor = mkOption {
> +      bantime.factor = mkOption {
>          default = "1";
>          type = types.str;

Fixed.
