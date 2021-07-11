From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junixsocket: 1.3 -> 2.3.4
Date: Sun, 11 Jul 2021 21:17:22 +0000
Message-ID: <98130.rc667536647@nixpkgs.nixlore.dev>
In-Reply-To: <98130.patch.864317170e29@nixpkgs.nixlore.dev>
References: <98130@nixpkgs.nixlore.dev> <98130.patch.864317170e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98130#discussion_r667536647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/junixsocket/default.nix b/pkgs/development/libraries/java/junixsocket/default.nix
> @@ -1,42 +1,44 @@
> [...]
> -
> -stdenv.mkDerivation rec {
> -  name = "junixsocket-1.3";
> -
> +{ lib, stdenv, fetchurl, jre, runtimeShell }:
> +let
> +  pname = "junixsocket";
> +  version = "2.3.4";

```suggestion
{ lib, stdenv, fetchurl, jre, runtimeShell }:

let
```
