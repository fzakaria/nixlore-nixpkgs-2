From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoda: 1.9.0 -> 1.9.1
Date: Mon, 25 Oct 2021 19:26:18 +0000
Message-ID: <142796.rc735895518@nixpkgs.nixlore.dev>
In-Reply-To: <142796.rc735893767@nixpkgs.nixlore.dev>
References: <142796@nixpkgs.nixlore.dev> <142796.rc735893767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142796#discussion_r735895518
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/yoda/default.nix b/pkgs/development/libraries/physics/yoda/default.nix
> @@ -1,39 +1,14 @@
> -{ lib, stdenv, fetchurl, fetchpatch, python, root, makeWrapper, zlib, withRootSupport ? false }:
> +{ lib, stdenv, fetchurl, python, root, makeWrapper, zlib, withRootSupport ? false }:

It can be `python2` or `python3` with `python3` being used by default in all-packages
