From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tinyproxy: 1.10.0 -> 1.11.0
Date: Tue, 18 May 2021 01:12:56 +0000
Message-ID: <122757.rc633963008@nixpkgs.nixlore.dev>
In-Reply-To: <122757.patch.ba20ae8053ca@nixpkgs.nixlore.dev>
References: <122757@nixpkgs.nixlore.dev> <122757.patch.ba20ae8053ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122757#discussion_r633963008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tinyproxy/default.nix b/pkgs/tools/networking/tinyproxy/default.nix
> @@ -1,55 +1,26 @@
> -{ lib, stdenv, fetchFromGitHub, autoreconfHook, asciidoc, libxml2,
> -  libxslt, docbook_xsl }:
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, perl, withDebug ? false }:
>  
> +with lib;
>  stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation rec {
```
