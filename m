From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabula-java: Init at 1.04
Date: Wed, 27 Jan 2021 08:58:23 +0000
Message-ID: <110905.rc565131985@nixpkgs.nixlore.dev>
In-Reply-To: <110905.patch.c6aa16f6159e@nixpkgs.nixlore.dev>
References: <110905@nixpkgs.nixlore.dev> <110905.patch.c6aa16f6159e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110905#discussion_r565131985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tabula-java/default.nix b/pkgs/applications/misc/tabula-java/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchurl, jre, makeWrapper }:
> +
> +
> +stdenv.mkDerivation rec {

```suggestion
{ stdenv, fetchurl, jre, makeWrapper }:

stdenv.mkDerivation rec {
```
