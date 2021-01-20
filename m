From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlx-cli: init at 0.2.0
Date: Wed, 20 Jan 2021 08:12:57 +0000
Message-ID: <109917.rc560752542@nixpkgs.nixlore.dev>
In-Reply-To: <109917.rc560210823@nixpkgs.nixlore.dev>
References: <109917@nixpkgs.nixlore.dev> <109917.rc560210823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109917#discussion_r560752542
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/sqlx-cli/default.nix b/pkgs/development/tools/rust/sqlx-cli/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, rustPlatform, fetchFromGitHub, pkgconfig, openssl }:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "sqlx-cli";
> +  version = "0.2.0";

I'm confused since the CLI tool has a different version than the libs: https://github.com/launchbadge/sqlx/blob/master/sqlx-cli/Cargo.toml#L3
I think it makes more sense to keep the CLI version.
