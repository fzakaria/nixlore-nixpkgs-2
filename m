From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upx: 3.96 -> 4.0.1
Date: Tue, 22 Nov 2022 13:52:24 +0000
Message-ID: <202254.rc1029355357@nixpkgs.nixlore.dev>
In-Reply-To: <202254.rc1029330840@nixpkgs.nixlore.dev>
References: <202254@nixpkgs.nixlore.dev> <202254.rc1029330840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202254#discussion_r1029355357
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/upx/default.nix b/pkgs/tools/compression/upx/default.nix
> @@ -1,31 +1,14 @@
> [...]
> +{ lib, stdenv, fetchurl, cmake }:
>  
>  stdenv.mkDerivation rec {
>    pname = "upx";
> -  version = "3.96";
> +  version = "4.0.1";
>    src = fetchurl {
>      url = "https://github.com/upx/upx/releases/download/v${version}/${pname}-${version}-src.tar.xz";

I updated the PR to use `fetchFromGitHub`.
