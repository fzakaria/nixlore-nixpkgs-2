From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opensmt: 20101017 -> 2.0.1
Date: Sun, 10 Jan 2021 19:19:42 +0000
Message-ID: <102421.rc554610725@nixpkgs.nixlore.dev>
In-Reply-To: <102421.rc554571939@nixpkgs.nixlore.dev>
References: <102421@nixpkgs.nixlore.dev> <102421.rc554571939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102421#discussion_r554610725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/opensmt/default.nix b/pkgs/applications/science/logic/opensmt/default.nix
> @@ -1,25 +1,38 @@
> -{ stdenv, fetchurl, automake, libtool, autoconf, intltool, perl
> -, gmpxx, flex, bison
> +{ stdenv, lib, fetchFromGitHub
> +, cmake, libedit, gmpxx, bison, flex
> +, enableReadline ? false, readline

Someone maybe cares about this.
