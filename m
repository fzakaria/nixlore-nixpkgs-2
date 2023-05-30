From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: enable more features
Date: Tue, 30 May 2023 14:10:16 +0000
Message-ID: <218934.rc1210338957@nixpkgs.nixlore.dev>
In-Reply-To: <218934.patch.442ed278ff5d@nixpkgs.nixlore.dev>
References: <218934@nixpkgs.nixlore.dev> <218934.patch.442ed278ff5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218934#discussion_r1210338957
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -68,17 +72,19 @@ let
> [...]
> +      "--with-ldap"
>        "--with-openssl"
>        "--with-libxml"
>        "--with-icu"
>        "--sysconfdir=/etc"
>        "--libdir=$(lib)/lib"
>        "--with-system-tzdata=${tzdata}/share/zoneinfo"
> -      "--enable-debug"

Removing that should come with a motivation.
