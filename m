From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dosemu2: init at git 2020-11-04
Date: Tue, 24 Nov 2020 22:49:01 +0000
Message-ID: <102819.rc529963855@nixpkgs.nixlore.dev>
In-Reply-To: <102819.patch.dc2e34075dbc@nixpkgs.nixlore.dev>
References: <102819@nixpkgs.nixlore.dev> <102819.patch.dc2e34075dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102819#discussion_r529963855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dosemu2/default.nix b/pkgs/misc/emulators/dosemu2/default.nix
> @@ -0,0 +1,73 @@
> +{ stdenv, fetchFromGitHub, fetchurl,
> +bison, flex, SDL2, udev, libslirp, json_c, autoconf, automake,
> +pkg-config, libbsd, hexdump, slang, xorg, readline, libao,
> +gpm, munt, libieee1284 }:
> +stdenv.mkDerivation {

```suggestion
{ stdenv, fetchFromGitHub, fetchurl
, bison, flex, SDL2, udev, libslirp, json_c, autoconf, automake
, pkg-config, libbsd, hexdump, slang, xorg, readline, libao
, gpm, munt, libieee1284 }:

stdenv.mkDerivation {
```
