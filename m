From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtheora: Fix compilation when MACOSX_DEPLOYMENT_TARGET=11
Date: Wed, 31 Mar 2021 11:01:05 +0000
Message-ID: <118132.rc604799784@nixpkgs.nixlore.dev>
In-Reply-To: <118132.patch.ce52305bd858@nixpkgs.nixlore.dev>
References: <118132@nixpkgs.nixlore.dev> <118132.patch.ce52305bd858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118132#discussion_r604799784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtheora/default.nix b/pkgs/development/libraries/libtheora/default.nix
> @@ -1,4 +1,4 @@
> -{lib, stdenv, fetchurl, libogg, libvorbis, pkg-config}:
> +{lib, stdenv, fetchurl, libogg, libvorbis, pkg-config, automake, autoconf, libtool}:

```suggestion
{ lib, stdenv, fetchurl, libogg, libvorbis, pkg-config, autoreconfHook }:
```
