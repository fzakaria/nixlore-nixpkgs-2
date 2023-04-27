From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fail2ban: update bantime options
Date: Thu, 27 Apr 2023 07:03:29 +0000
Message-ID: <226693.rc1178710361@nixpkgs.nixlore.dev>
In-Reply-To: <226693.patch.c70dc0596b73@nixpkgs.nixlore.dev>
References: <226693@nixpkgs.nixlore.dev> <226693.patch.c70dc0596b73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226693#discussion_r1178710361
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -201,6 +201,7 @@ in
>            socket    = /run/fail2ban/fail2ban.sock
>            pidfile   = /run/fail2ban/fail2ban.pid
>            dbfile    = /var/lib/fail2ban/fail2ban.sqlite3
> +          allowipv6 = auto

As [documented](https://github.com/NixOS/nixpkgs/pull/226693#issue-1671812365), this PR is about fixing the relevant issue. Please put other concerns in a different PR.

By the way, `auto` is already the default value according to the documentation: https://github.com/fail2ban/fail2ban/blob/ca4af85cd7743f8989fab7b1890d5cb73c61bde0/config/fail2ban.conf#L61.
