From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: 85.0.2 -> 86.0; firefox-esr: 78.7.1esr -> 78.8.0esr; rust-cbindgen: 0.15.0 -> 0.17.0
Date: Tue, 23 Feb 2021 19:55:08 +0000
Message-ID: <114152.rc581344702@nixpkgs.nixlore.dev>
In-Reply-To: <114152.rc581313214@nixpkgs.nixlore.dev>
References: <114152@nixpkgs.nixlore.dev> <114152.rc581313214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114152#discussion_r581344702
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cbindgen/default.nix b/pkgs/development/tools/rust/cbindgen/default.nix
> @@ -1,23 +1,32 @@
> -{ lib, stdenv, fetchFromGitHub, rustPlatform, Security }:
> +{ lib, stdenv, fetchFromGitHub, rustPlatform, python3Packages, Security }:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "rust-cbindgen";
> -  version = "0.15.0";
> +  version = "0.16.0";

Nope, I apparently forgot to add a local change I have lying around. Will fix asap. Thanks for spotting this.
