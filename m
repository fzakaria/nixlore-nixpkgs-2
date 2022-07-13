From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ballerina: init at 2201.1.0
Date: Wed, 13 Jul 2022 16:29:26 +0000
Message-ID: <181319.rc920282921@nixpkgs.nixlore.dev>
In-Reply-To: <181319.patch.cd3591f562d5@nixpkgs.nixlore.dev>
References: <181319@nixpkgs.nixlore.dev> <181319.patch.cd3591f562d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181319#discussion_r920282921
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ballerina/default.nix b/pkgs/development/compilers/ballerina/default.nix
> @@ -0,0 +1,48 @@
> +{ ballerina, lib, writeText, runCommand, makeWrapper, fetchzip, stdenv, jdk11 }:
> +let

This `let` statement can be ommited by just using `stdenv.mkDerivation rec`.
