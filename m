From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dont run cppcheck linter
Date: Thu, 16 Feb 2023 01:14:56 +0000
Message-ID: <216543.rc1107906759@nixpkgs.nixlore.dev>
In-Reply-To: <216543.patch.02124bbb7ea7@nixpkgs.nixlore.dev>
References: <216543@nixpkgs.nixlore.dev> <216543.patch.02124bbb7ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216543#discussion_r1107906759
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/rsstail/default.nix b/pkgs/applications/networking/feedreaders/rsstail/default.nix
> @@ -1,18 +1,17 @@
> -{ lib, stdenv, fetchFromGitHub, cppcheck, libmrss, libiconv }:
> +{ lib, stdenv, fetchFromGitHub, libmrss, libiconv }:
>  
>  stdenv.mkDerivation {
>    pname = "rsstail";
>    version = "2.1";
>  
>    src = fetchFromGitHub {

That was crazy!
