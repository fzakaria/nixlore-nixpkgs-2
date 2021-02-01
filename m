From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Mon, 01 Feb 2021 12:08:26 +0000
Message-ID: <105815.rc567775337@nixpkgs.nixlore.dev>
In-Reply-To: <105815.rc567504314@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev> <105815.rc567504314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#discussion_r567775337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
> @@ -1,48 +1,60 @@
> -{ lib, stdenv, fetchurl, perl, unzip, glibc, zlib, setJavaClassPath }:
> +{ lib, stdenv, fetchurl, perl, unzip, glibc, zlib, setJavaClassPath, darwin, openssl }:

You forgot the inherit.
