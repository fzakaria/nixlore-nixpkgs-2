From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mit-scheme: 10.1.10 -> 11.2
Date: Sat, 07 Aug 2021 17:33:29 +0000
Message-ID: <133017.rc684658526@nixpkgs.nixlore.dev>
In-Reply-To: <133017.patch.f047ae82cdac@nixpkgs.nixlore.dev>
References: <133017@nixpkgs.nixlore.dev> <133017.patch.f047ae82cdac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133017#discussion_r684658526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mit-scheme/default.nix b/pkgs/development/compilers/mit-scheme/default.nix
> @@ -1,12 +1,13 @@
>  { fetchurl, lib, stdenv, makeWrapper, gnum4, texinfo, texLive, automake,
> +  autoconf, libtool, ghostscript, ncurses,
>    enableX11 ? false, xlibsWrapper ? null }:

```suggestion
  enableX11 ? false, xlibsWrapper }:
```
