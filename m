From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: 2021-10-25 -> 2021-11-29
Date: Thu, 25 Nov 2021 16:52:52 +0000
Message-ID: <147373.rc757040185@nixpkgs.nixlore.dev>
In-Reply-To: <147373.patch.71d446eb25a7@nixpkgs.nixlore.dev>
References: <147373@nixpkgs.nixlore.dev> <147373.patch.71d446eb25a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147373#discussion_r757040185
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
> @@ -28,32 +28,6 @@ rustPlatform.buildRustPackage rec {
>      ./ignore-git-and-rustfmt-tests.patch
>    ];
>  
> -  # Revert edition 2021 related code since we have rust 1.55.0 in nixpkgs currently.
> -  # Remove them when we have rust >= 1.56.0
> -  # They change Cargo.toml so go `cargoPatches`.
> -  cargoPatches = [
> -    (fetchpatch {

`fetchpatch` is now unused in parameters.
