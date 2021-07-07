From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make namazu package build
Date: Wed, 07 Jul 2021 08:21:15 +0000
Message-ID: <129400.rc665151738@nixpkgs.nixlore.dev>
In-Reply-To: <129400.patch.7100800ca6e8@nixpkgs.nixlore.dev>
References: <129400@nixpkgs.nixlore.dev> <129400.patch.7100800ca6e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129400#discussion_r665151738
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/namazu/default.nix b/pkgs/tools/text/namazu/default.nix
> @@ -1,30 +1,21 @@
> -{ fetchurl, lib, stdenv, perl }:
> +{ fetchurl, lib, stdenv, perl, perlPackages }:

```suggestion
{ fetchurl, lib, stdenv, perl, perlPackages, makeWrapper }:
```
