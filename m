From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: add option to use p11-kit
Date: Mon, 23 Nov 2020 16:18:53 +0000
Message-ID: <96763.rc528827996@nixpkgs.nixlore.dev>
In-Reply-To: <96763.rc528658199@nixpkgs.nixlore.dev>
References: <96763@nixpkgs.nixlore.dev> <96763.rc528658199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96763#discussion_r528827996
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nss/default.nix b/pkgs/development/libraries/nss/default.nix
> @@ -1,4 +1,11 @@
> -{ stdenv, fetchurl, nspr, perl, zlib, sqlite, darwin, fixDarwinDylibNames, buildPackages, ninja }:
> +{ stdenv, fetchurl, nspr, perl, zlib
> +, sqlite, ninja
> +, darwin, fixDarwinDylibNames, buildPackages
> +, p11-kit ? null
> +, useP11kit ? true

Done.
