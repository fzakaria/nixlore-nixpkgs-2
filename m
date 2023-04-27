From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fail2ban: update bantime options
Date: Thu, 27 Apr 2023 07:17:07 +0000
Message-ID: <226693.rc1178723254@nixpkgs.nixlore.dev>
In-Reply-To: <226693.rc1178710361@nixpkgs.nixlore.dev>
References: <226693@nixpkgs.nixlore.dev> <226693.rc1178710361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226693#discussion_r1178723254
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -201,6 +201,7 @@ in
>            socket    = /run/fail2ban/fail2ban.sock
>            pidfile   = /run/fail2ban/fail2ban.pid
>            dbfile    = /var/lib/fail2ban/fail2ban.sqlite3
> +          allowipv6 = auto

Removed.
By default fail2ban displays a warning:
```
fail2ban-server[337872]: 2023-04-26 19:42:49,480 fail2ban.configreader   [337872]: WARNING 'allowipv6' not defined in 'Definition'. Using default one: 'auto'
```
