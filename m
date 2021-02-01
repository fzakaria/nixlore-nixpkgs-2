From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openboardview: Init at 8.0
Date: Mon, 01 Feb 2021 12:11:00 +0000
Message-ID: <108999.rc567776937@nixpkgs.nixlore.dev>
In-Reply-To: <108999.patch.491339a6f64d@nixpkgs.nixlore.dev>
References: <108999@nixpkgs.nixlore.dev> <108999.patch.491339a6f64d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108999#discussion_r567776937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openboardviewer/default.nix b/pkgs/applications/science/electronics/openboardviewer/default.nix
> @@ -0,0 +1,66 @@
> +{ stdenv, lib, fetchurl, fetchFromGitHub,
> +  gnumake, cmake, python3Full, pkg-config,
> +  zlib, sqlite, fontconfig, gtk3, gcc10,
> +  SDL2 }:

```suggestion
{ stdenv, lib, fetchurl, fetchFromGitHub
, gnumake, cmake, python3Full, pkg-config
, zlib, sqlite, fontconfig, gtk3, gcc10
, SDL2 }:
```
