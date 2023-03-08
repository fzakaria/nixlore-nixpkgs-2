From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbacktrace: Add support for NIX_DEBUG_INFO_DIRS
Date: Wed, 08 Mar 2023 23:24:22 +0000
Message-ID: <207611.rc1130191534@nixpkgs.nixlore.dev>
In-Reply-To: <207611.rc1129398228@nixpkgs.nixlore.dev>
References: <207611@nixpkgs.nixlore.dev> <207611.rc1129398228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207611#discussion_r1130191534
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbacktrace/default.nix b/pkgs/development/libraries/libbacktrace/default.nix
> @@ -1,22 +1,52 @@
> [...]
> -let
> -  yesno = b: if b then "yes" else "no";
> -in stdenv.mkDerivation rec {
> +
> +stdenv.mkDerivation {
>    pname = "libbacktrace";
> -  version = "2020-05-13";
> +  version = "unstable-2022-12-16";

It is a nixpkgs convention: https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
