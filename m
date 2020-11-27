From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ogre: 1.12.1 -> 1.12.9, cegui: enable build on darwin
Date: Fri, 27 Nov 2020 23:33:44 +0000
Message-ID: <99727.rc531807324@nixpkgs.nixlore.dev>
In-Reply-To: <99727.patch.e11daabea8f9@nixpkgs.nixlore.dev>
References: <99727@nixpkgs.nixlore.dev> <99727.patch.e11daabea8f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99727#discussion_r531807324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cegui/default.nix b/pkgs/development/libraries/cegui/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, cmake, ogre, freetype, boost, expat }:
> +{ stdenv, fetchurl, lib, cmake, ogre, freetype, boost, expat, libiconv }:

```suggestion
{ stdenv, fetchurl, cmake, ogre, freetype, boost, expat, libiconv }:
```
