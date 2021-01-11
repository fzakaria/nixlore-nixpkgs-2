From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-binutils: init at 0.3.3
Date: Mon, 11 Jan 2021 07:09:43 +0000
Message-ID: <108410.rc554820807@nixpkgs.nixlore.dev>
In-Reply-To: <108410.patch.a299826a27d7@nixpkgs.nixlore.dev>
References: <108410@nixpkgs.nixlore.dev> <108410.patch.a299826a27d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108410#discussion_r554820807
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-binutils/default.nix b/pkgs/development/tools/rust/cargo-binutils/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, lib, fetchFromGitHub, rustPlatform, runCommand }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "cargo-binutils";
> +  version = "0.3.3";
> +
> +  src = let

```suggestion
  # Upstream doesn't commit `Cargo.lock`, see https://github.com/rust-embedded/cargo-binutils/pull/99
  src = let
```
