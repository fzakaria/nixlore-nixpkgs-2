From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elf2uf2-rs: Init at 2021-12-12
Date: Sun, 09 Jan 2022 08:01:31 +0000
Message-ID: <154081.rc780747487@nixpkgs.nixlore.dev>
In-Reply-To: <154081.patch.250cadf958c8@nixpkgs.nixlore.dev>
References: <154081@nixpkgs.nixlore.dev> <154081.patch.250cadf958c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154081#discussion_r780747487
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/elf2uf2-rs/default.nix b/pkgs/development/embedded/elf2uf2-rs/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, rustPlatform, fetchFromGitHub, pkg-config, udev }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "elf2uf2-rs";
> +  version = "91ae98873ed01971ab1543b98266a5ad2ec09210";

This is tooooo long for `version`. You may use `unstable-2021-12-12` or any version scheme proposed in [RFC 0107](https://github.com/NixOS/rfcs/blob/083116c0be0315977d7852b02b3f54c1fb766e62/rfcs/0107-version-normalization.md).
