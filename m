From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgmodeler: 0.9.2 -> 0.9.3
Date: Wed, 06 Jan 2021 13:20:27 +0000
Message-ID: <108463.rc552602317@nixpkgs.nixlore.dev>
In-Reply-To: <108463.patch.44d18368d1f4@nixpkgs.nixlore.dev>
References: <108463@nixpkgs.nixlore.dev> <108463.patch.44d18368d1f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108463#discussion_r552602317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pgmodeler/default.nix b/pkgs/applications/misc/pgmodeler/default.nix
> @@ -1,16 +1,23 @@
> -{ stdenv, lib, fetchFromGitHub, pkgconfig, qmake, mkDerivation,
> -  qtsvg,
> -  libxml2, postgresql }:
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +, pkgconfig

```suggestion
, pkg-config
```
