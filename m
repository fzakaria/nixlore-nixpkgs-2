From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avy: 2017.10.16 -> cav19
Date: Sun, 20 Sep 2020 13:55:23 +0000
Message-ID: <98239.rc491694018@nixpkgs.nixlore.dev>
In-Reply-To: <98239.rc491526369@nixpkgs.nixlore.dev>
References: <98239@nixpkgs.nixlore.dev> <98239.rc491526369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98239#discussion_r491694018
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/avy/default.nix b/pkgs/applications/science/logic/avy/default.nix
> @@ -1,13 +1,13 @@
>  { stdenv, fetchgit, cmake, zlib, boost }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {
>    pname = "avy";
> -  version = "2017.10.16";
> +  version = "cav19";

The problem with that way is it leaves us with loads of tiny commits and includes intermediate non-working versions. I find if I'm going to pull that back down and do a squash it's usually just as much work as making the change myself.
