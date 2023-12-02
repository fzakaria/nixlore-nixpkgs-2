From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srm: 1.2.15 -> 1.2.15-unstable-2017-12-18
Date: Sat, 02 Dec 2023 16:10:48 +0000
Message-ID: <236001.rc1412833178@nixpkgs.nixlore.dev>
In-Reply-To: <236001.rc1412831957@nixpkgs.nixlore.dev>
References: <236001@nixpkgs.nixlore.dev> <236001.rc1412831957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236001#discussion_r1412833178
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/srm/default.nix b/pkgs/tools/security/srm/default.nix
> @@ -1,14 +1,18 @@
> -{ lib, stdenv, fetchurl }:
> +{ lib, stdenv, fetchsvn, autoreconfHook }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "srm";
> -  version = "1.2.15";
> +  version = "unstable-2017-12-18";

done
