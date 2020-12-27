From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmesode: 0.9.3 -> 0.10.1
Date: Sun, 27 Dec 2020 14:24:05 +0000
Message-ID: <107643.rc549119304@nixpkgs.nixlore.dev>
In-Reply-To: <107643.patch.7a27de1418a0@nixpkgs.nixlore.dev>
References: <107643@nixpkgs.nixlore.dev> <107643.patch.7a27de1418a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107643#discussion_r549119304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmesode/default.nix b/pkgs/development/libraries/libmesode/default.nix
> @@ -1,32 +1,33 @@
> -{ stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, libtool, openssl, expat, pkgconfig, check }:
> +{ stdenv
> +, fetchFromGitHub
> +, fetchpatch

```suggestion
```
