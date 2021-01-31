From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Sun, 31 Jan 2021 08:45:22 +0000
Message-ID: <109094.rc567390017@nixpkgs.nixlore.dev>
In-Reply-To: <109094.rc567313218@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev> <109094.rc567313218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#discussion_r567390017
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/copy-modules-closure/default.nix b/pkgs/build-support/kernel/copy-modules-closure/default.nix
> @@ -0,0 +1,14 @@
> +{ lib, rustPlatform, nukeReferences, kmod }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "copy-modules-closure";
> +  version = "0.1.0";
> +  src = ./.;
> +  cargoSha256 = "sha256-EJED45EoPp2Oq7cIenM6UPicr5KxHYVOZVfVM9PwCiQ=";

good to know, thanks!
