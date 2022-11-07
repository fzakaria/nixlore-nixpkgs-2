From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] netatalk: FreeBSD patchset 3.1.13_3, critical fix
Date: Mon, 07 Nov 2022 02:32:28 +0000
Message-ID: <198513.rc1014955959@nixpkgs.nixlore.dev>
In-Reply-To: <198513.patch.30ae46ffd776@nixpkgs.nixlore.dev>
References: <198513@nixpkgs.nixlore.dev> <198513.patch.30ae46ffd776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198513#discussion_r1014955959
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/netatalk/default.nix b/pkgs/tools/filesystems/netatalk/default.nix
> @@ -1,7 +1,6 @@
> -{ fetchurl, lib, stdenv, autoreconfHook, pkg-config, perl, python3
> -, db, libgcrypt, avahi, libiconv, pam, openssl, acl
> -, ed, libtirpc, libevent, fetchpatch
> -}:
> +{ fetchurl, lib, stdenv, autoreconfHook, pkg-config, perl, python3, db

One per line, asciibetical ordering, starting with 

```
{ lib
, stdenv
, fetchurl
, fetchpatch
, ...
}
```
