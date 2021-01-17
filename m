From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _389-ds-base: 1.3.9.1 -> 1.4.4.10
Date: Sun, 17 Jan 2021 12:13:19 +0000
Message-ID: <109623.rc559172671@nixpkgs.nixlore.dev>
In-Reply-To: <109623.patch.c2048a238cc8@nixpkgs.nixlore.dev>
References: <109623@nixpkgs.nixlore.dev> <109623.patch.c2048a238cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109623#discussion_r559172671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/389/default.nix b/pkgs/servers/ldap/389/default.nix
> @@ -1,30 +1,85 @@
> -{ lib, stdenv, fetchurl, fetchpatch, autoreconfHook, pkgconfig, doxygen, perl, pam, nspr, nss, openldap
> -, db, cyrus_sasl, svrcore, icu, net-snmp, kerberos, pcre, perlPackages, libevent, openssl, python
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, fetchpatch
> +, autoreconfHook
> +, pkgconfig

```suggestion
, pkg-config
```
