From: "maxhbr" <maxhbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: init at 1.8.11
Date: Mon, 22 Feb 2021 06:16:58 +0000
Message-ID: <113935.rc580006017@nixpkgs.nixlore.dev>
In-Reply-To: <113935.rc579903901@nixpkgs.nixlore.dev>
References: <113935@nixpkgs.nixlore.dev> <113935.rc579903901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113935#discussion_r580006017
X-GitHub-Login: maxhbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/freeplane/default.nix b/pkgs/applications/misc/freeplane/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, lib, fetchurl, unzip, makeWrapper, jre }:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.8.11";
> +  pname = "freeplane";
> +
> +  src = fetchurl {

The funny workaround in https://github.com/NixOS/nixpkgs/issues/60157#issuecomment-524965720 might work ...
