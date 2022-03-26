From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: init at 4.0.1
Date: Sat, 26 Mar 2022 12:23:58 +0000
Message-ID: <165183.rc835758974@nixpkgs.nixlore.dev>
In-Reply-To: <165183.patch.d7e9eb35e20e@nixpkgs.nixlore.dev>
References: <165183@nixpkgs.nixlore.dev> <165183.patch.d7e9eb35e20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165183#discussion_r835758974
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nominatim/default.nix b/pkgs/servers/nominatim/default.nix
> @@ -0,0 +1,69 @@
> +{
> +  stdenv, lib, fetchFromGitHub, fetchurl,
> +  clang-tools, cmake, bzip2, zlib, expat, boost, git, pandoc, gzip,
> +  postgresql_12,
> +  python3, python3Packages, php

```suggestion
{ stdenv, lib, fetchFromGitHub, fetchurl
, clang-tools, cmake, bzip2, zlib, expat, boost, git, pandoc, gzip
, postgresql_12
, python3, python3Packages, php
```
