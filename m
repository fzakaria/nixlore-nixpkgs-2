From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.trytond: 6.2.6 -> 6.4.0
Date: Sun, 08 May 2022 21:12:34 +0000
Message-ID: <171354.rc867542311@nixpkgs.nixlore.dev>
In-Reply-To: <171354.patch.995979860bbb@nixpkgs.nixlore.dev>
References: <171354@nixpkgs.nixlore.dev> <171354.patch.995979860bbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171354#discussion_r867542311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trytond/default.nix b/pkgs/development/python-modules/trytond/default.nix
> @@ -13,44 +12,30 @@
> [...]
> -, simplejson
>  , html2text
> -, psycopg2
> -, withPostgresql ? true
> +, weasyprint
> +, gevent
> +, pillow
> +, withPostgresql ? true, psycopg2

Please remove the flag. If in one python env both trytonds exists python gets really confused.
