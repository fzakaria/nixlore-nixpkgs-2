From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Sun, 08 Oct 2023 15:29:47 +0000
Message-ID: <259629.rc1349722609@nixpkgs.nixlore.dev>
In-Reply-To: <259629.patch.1fa018a84fd3@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev> <259629.patch.1fa018a84fd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#discussion_r1349722609
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sigrok-cli/default.nix b/pkgs/development/tools/sigrok-cli/default.nix
> @@ -1,22 +1,23 @@
> -{ lib, stdenv, fetchurl, pkg-config, glib, libsigrok, libsigrokdecode }:
> +{ lib, stdenv, fetchgit, autoreconfHook, pkg-config, glib, libsigrok, libsigrokdecode }:
>  
>  stdenv.mkDerivation rec {
>    pname = "sigrok-cli";
> -  version = "0.7.2";
> +  version = "nightly-2023-04-07";

Same [here](https://sigrok.org/gitweb/?p=sigrok-cli.git;a=commit;h=9d9f7b82008e3b3665bda12a63a3339e9f7aabc3): author date is 2023-04-07 while committer date is 2023-04-09.
