From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc: update 1.7.4 -> unstable-2021-08-03
Date: Sun, 08 May 2022 23:18:21 +0000
Message-ID: <171301.rc867554427@nixpkgs.nixlore.dev>
In-Reply-To: <171301.patch.db93a10d817e@nixpkgs.nixlore.dev>
References: <171301@nixpkgs.nixlore.dev> <171301.patch.db93a10d817e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171301#discussion_r867554427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/rc/default.nix b/pkgs/shells/rc/default.nix
> @@ -1,42 +1,42 @@
> -{ lib, stdenv, fetchurl, autoreconfHook
> -, ncurses #acinclude.m4 wants headers for tgetent().
> -, historySupport ? false
> -, readline ? null
> -}:
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, byacc
> +, ncurses # acinclude.m4 wants headers for tgetent().
> +, historySupport ? false, readline ? null }:

```suggestion
{ lib, stdenv, fetchFromGitHub, autoreconfHook, byacc
, ncurses, readline
, historySupport ? false, readlineSupport ? true }:
```
