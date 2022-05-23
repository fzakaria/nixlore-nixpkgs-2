From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlx-cli: 0.5.11 -> 0.5.13
Date: Mon, 23 May 2022 00:48:36 +0000
Message-ID: <173507.rc878953414@nixpkgs.nixlore.dev>
In-Reply-To: <173507.rc878634432@nixpkgs.nixlore.dev>
References: <173507@nixpkgs.nixlore.dev> <173507.rc878634432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173507#discussion_r878953414
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/sqlx-cli/default.nix b/pkgs/development/tools/rust/sqlx-cli/default.nix
> @@ -1,17 +1,17 @@
> -{ stdenv, lib, rustPlatform, fetchFromGitHub, pkg-config, openssl, SystemConfiguration, CoreFoundation, Security, libiconv }:
> +{ stdenv, lib, rustPlatform, fetchFromGitHub, pkg-config, openssl, SystemConfiguration, CoreFoundation, Security, libiconv, testVersion, sqlx-cli }:

Though ofborg does not really catch everything, we try to avoid using aliases:

https://github.com/NixOS/nixpkgs/blob/41808d42d21f685e3fd3cdb2c9f04082f0818e30/pkgs/top-level/aliases.nix#L1256
