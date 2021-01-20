From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlx-cli: init at 0.2.0
Date: Wed, 20 Jan 2021 08:51:12 +0000
Message-ID: <109917.rc560781637@nixpkgs.nixlore.dev>
In-Reply-To: <109917.rc560210823@nixpkgs.nixlore.dev>
References: <109917@nixpkgs.nixlore.dev> <109917.rc560210823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109917#discussion_r560781637
X-GitHub-Login: SuperSandro2000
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

The GitHub tags list 0.4.2 so the version is that. Doing it your way prevents auto updates and everyone thinks it is a mistake.
