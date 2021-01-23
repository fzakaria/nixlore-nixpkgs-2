From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sord: 0.16.4 -> unstable-2021-01-12
Date: Sat, 23 Jan 2021 20:58:52 +0000
Message-ID: <110612.rc563198772@nixpkgs.nixlore.dev>
In-Reply-To: <110612.rc563197192@nixpkgs.nixlore.dev>
References: <110612@nixpkgs.nixlore.dev> <110612.rc563197192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110612#discussion_r563198772
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sord/default.nix b/pkgs/development/libraries/sord/default.nix
> @@ -1,12 +1,16 @@
> -{ lib, stdenv, fetchurl, pkg-config, python3, serd, pcre, wafHook }:
> +{ lib, stdenv, fetchFromGitHub, pkg-config, python3, serd, pcre, wafHook }:
>  
>  stdenv.mkDerivation rec {
>    pname = "sord";
> -  version = "0.16.4";
> +  version = "0.16.8-20210112";

Was this documented somewhere?
