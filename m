From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] applications/misc: deprecate phases
Date: Thu, 05 Aug 2021 18:15:55 +0000
Message-ID: <132541.rc683684869@nixpkgs.nixlore.dev>
In-Reply-To: <132541.rc682694684@nixpkgs.nixlore.dev>
References: <132541@nixpkgs.nixlore.dev> <132541.rc682694684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132541#discussion_r683684869
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/minergate/default.nix b/pkgs/applications/misc/minergate/default.nix
> @@ -1,16 +1,16 @@
>  { fetchurl, lib, stdenv, dpkg, makeWrapper, fontconfig, freetype, openssl, xorg, xkeyboard_config }:
>  
>  stdenv.mkDerivation {
> -  version = "8.1";
> +  version = "8.3";
>    pname = "minergate";
>    src = fetchurl {
>      url = "https://minergate.com/download/ubuntu";

when visiting the site itself i do not see the link provided here. maybe this specific program `minergate` is no longer developed.
should we keep it? there is also `minergate-cli` with an equal comit history: initial commit from 2018 and the rest are treewide changes.
