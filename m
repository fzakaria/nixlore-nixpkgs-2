From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmacct: 1.7.5 -> 1.7.6
Date: Sun, 03 Oct 2021 19:44:00 +0000
Message-ID: <140210.rc720877327@nixpkgs.nixlore.dev>
In-Reply-To: <140210.patch.fa3378e9c42c@nixpkgs.nixlore.dev>
References: <140210@nixpkgs.nixlore.dev> <140210.patch.fa3378e9c42c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140210#discussion_r720877327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pmacct/default.nix b/pkgs/tools/networking/pmacct/default.nix
> @@ -1,55 +1,80 @@
> [...]
> +, gnutlsSupport ? false, gnutls ? null
> +}:
>  
>  assert withJansson -> jansson != null;
>  assert withNflog -> libnetfilter_log != null;
>  assert withSQLite -> sqlite != null;
>  assert withPgSQL -> postgresql != null;
>  assert withMysql -> libmysqlclient != null;

This is deprecated and should be removed.
