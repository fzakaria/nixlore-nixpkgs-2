From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inetutils: 1.9.4 -> 2.0
Date: Sun, 25 Apr 2021 09:34:17 +0000
Message-ID: <120576.rc619784325@nixpkgs.nixlore.dev>
In-Reply-To: <120576.patch.2a51117bdd6c@nixpkgs.nixlore.dev>
References: <120576@nixpkgs.nixlore.dev> <120576.patch.2a51117bdd6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120576#discussion_r619784325
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/inetutils/default.nix b/pkgs/tools/networking/inetutils/default.nix
> @@ -1,18 +1,18 @@
>  { stdenv, lib, fetchurl, ncurses, perl, help2man }:
>  
>  stdenv.mkDerivation rec {
> -  name = "inetutils-1.9.4";
> +  name = "inetutils-2.0";
>  
>    src = fetchurl {
>      url = "mirror://gnu/inetutils/${name}.tar.gz";

Is it worth pulling the xz variant of the tarball instead?
