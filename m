From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcptrack: fix build on ncurses-6.3
Date: Sat, 11 Dec 2021 05:47:20 +0000
Message-ID: <148726.rc767093481@nixpkgs.nixlore.dev>
In-Reply-To: <148726.rc767093390@nixpkgs.nixlore.dev>
References: <148726@nixpkgs.nixlore.dev> <148726.rc767093390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148726#discussion_r767093481
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/tcptrack/default.nix b/pkgs/development/tools/misc/tcptrack/default.nix
> @@ -1,16 +1,26 @@
> -{ lib, stdenv, fetchFromGitHub, ncurses, libpcap }:
> +{ lib, stdenv, fetchFromGitHub, fetchpatch, ncurses, libpcap }:
>  
>  stdenv.mkDerivation rec {
>    pname = "tcptrack";
> -  version = "1.4.3";
> +  version = "1.4.3+unstable=2017-04-29";

also see https://github.com/NixOS/rfcs/pull/107/files#diff-4fd75917011dd2a385c5914029adc59f042e5c83c5dc922f37f73891c1152dd7R27
