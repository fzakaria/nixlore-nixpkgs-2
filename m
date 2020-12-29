From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redis: build with TLS support
Date: Tue, 29 Dec 2020 03:39:27 +0000
Message-ID: <107860.rc549556675@nixpkgs.nixlore.dev>
In-Reply-To: <107860.patch.17f33c9be14a@nixpkgs.nixlore.dev>
References: <107860@nixpkgs.nixlore.dev> <107860.patch.17f33c9be14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107860#discussion_r549556675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/redis/default.nix b/pkgs/servers/nosql/redis/default.nix
> @@ -1,4 +1,6 @@
> -{ stdenv, fetchurl, lua, pkgconfig, systemd, jemalloc, nixosTests }:
> +{ stdenv, fetchurl, lua, pkgconfig, systemd, jemalloc, openssl, nixosTests
> +, tlsSupport ? true

```suggestion
{ stdenv, fetchurl, lua, pkgconfig, systemd, jemalloc, nixosTests
, tlsSupport ? true, openssl
```
