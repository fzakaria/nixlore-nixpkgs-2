From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Sat, 06 May 2023 11:50:56 +0000
Message-ID: <201907.rc1186686064@nixpkgs.nixlore.dev>
In-Reply-To: <201907.rc1061511255@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev> <201907.rc1061511255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#discussion_r1186686064
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -137,8 +143,8 @@ in
>        };
>  
>        bantime-increment.factor = mkOption {
> -        default = "1";
> -        type = types.str;
> +        default = 1;
> +        type = types.int;
>          example = "4";

I left it as a string for more simplicity
