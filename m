From: "shanesveller" <shanesveller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlx-cli: 0.5.11 -> 0.5.13
Date: Sun, 22 May 2022 16:10:28 +0000
Message-ID: <173507.rc878893537@nixpkgs.nixlore.dev>
In-Reply-To: <173507.rc878634432@nixpkgs.nixlore.dev>
References: <173507@nixpkgs.nixlore.dev> <173507.rc878634432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173507#discussion_r878893537
X-GitHub-Login: shanesveller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/sqlx-cli/default.nix b/pkgs/development/tools/rust/sqlx-cli/default.nix
> @@ -1,17 +1,17 @@
> -{ stdenv, lib, rustPlatform, fetchFromGitHub, pkg-config, openssl, SystemConfiguration, CoreFoundation, Security, libiconv }:
> +{ stdenv, lib, rustPlatform, fetchFromGitHub, pkg-config, openssl, SystemConfiguration, CoreFoundation, Security, libiconv, testVersion, sqlx-cli }:

Replaced as of 61e1418f8affb9616f71d26c14e01824a722bcde - is there any context you can share for when I should prefer this style of call vs a direct import like I had in place originally?
