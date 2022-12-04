From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jna: init at 4.5.2
Date: Sun, 04 Dec 2022 23:04:25 +0000
Message-ID: <204315.rc1039045874@nixpkgs.nixlore.dev>
In-Reply-To: <204315.rc1038985023@nixpkgs.nixlore.dev>
References: <204315@nixpkgs.nixlore.dev> <204315.rc1038985023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204315#discussion_r1039045874
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/freenet/default.nix b/pkgs/applications/networking/p2p/freenet/default.nix
> @@ -1,15 +1,7 @@
> -{ lib, stdenv, fetchurl, jdk, bash, coreutils, substituteAll, nixosTests }:
> +{ lib, stdenv, fetchurl, jdk, bash, coreutils, substituteAll, nixosTests, jna }:
>  
>  let
>    version = "build01494";
> -  jna = fetchurl {

Done
