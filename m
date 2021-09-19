From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/rust: add missing fetchfromGitHub to derivation example
Date: Sun, 19 Sep 2021 13:56:44 +0000
Message-ID: <138528.rc711748974@nixpkgs.nixlore.dev>
In-Reply-To: <138528.patch.ddba13642faa@nixpkgs.nixlore.dev>
References: <138528@nixpkgs.nixlore.dev> <138528.patch.ddba13642faa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138528#discussion_r711748974
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -20,12 +20,16 @@ or use Mozilla's [Rust nightlies overlay](#using-the-rust-nightlies-overlay).
>  Rust applications are packaged by using the `buildRustPackage` helper from `rustPlatform`:
>  
>  ```nix
> -{ lib, rustPlatform }:
> +{ lib, fetchFromGitHub, rustPlatform }:
>  
> -rustPlatform.buildRustPackage rec {

`rec` on the builder is cleaner than `let`ting the `pname` and `version`, however.
