From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freeswitch: 1.10.3 -> 1.10.5
Date: Thu, 03 Sep 2020 06:53:06 +0000
Message-ID: <96987.rc482744153@nixpkgs.nixlore.dev>
In-Reply-To: <96987.patch.e184cede9210@nixpkgs.nixlore.dev>
References: <96987@nixpkgs.nixlore.dev> <96987.patch.e184cede9210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96987#discussion_r482744153
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spandsp/default.nix b/pkgs/development/libraries/spandsp/default.nix
> @@ -1,23 +1,24 @@
> -{stdenv, fetchurl, audiofile, libtiff}:
> +{ stdenv, fetchFromGitHub, audiofile, libtiff, autoreconfHook }:
>  stdenv.mkDerivation rec {
> -  version = "0.0.6";
> +  version = "3.0.0";

OpenWRT folks decided to package this as [separate package](https://github.com/openwrt/telephony/pull/563), maybe we should too?
