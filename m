From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: added support for rpcapd
Date: Fri, 20 Jan 2023 12:42:33 +0000
Message-ID: <211646.rc1082475727@nixpkgs.nixlore.dev>
In-Reply-To: <211646.patch.d64b30098b10@nixpkgs.nixlore.dev>
References: <211646@nixpkgs.nixlore.dev> <211646.patch.d64b30098b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211646#discussion_r1082475727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpcap/default.nix b/pkgs/development/libraries/libpcap/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, flex, bison, bluez, pkg-config, withBluez ? false }:
> +{ lib, stdenv, fetchurl, flex, bison, bluez, libxcrypt, pkg-config, withBluez ? false, withRemote ? false }:

```suggestion
{ lib
, stdenv
, fetchurl
, flex
, bison
, bluez
, libxcrypt
, pkg-config
, withBluez ? false
, withRemote ? false
}:
```
