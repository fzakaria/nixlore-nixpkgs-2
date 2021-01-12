From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: add option to use p11-kit
Date: Tue, 12 Jan 2021 13:05:36 +0000
Message-ID: <96763.rc555755259@nixpkgs.nixlore.dev>
In-Reply-To: <96763.rc555724396@nixpkgs.nixlore.dev>
References: <96763@nixpkgs.nixlore.dev> <96763.rc555724396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96763#discussion_r555755259
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nss/default.nix b/pkgs/development/libraries/nss/default.nix
> @@ -1,9 +1,14 @@
> -{ stdenv, fetchurl, nspr, perl, zlib, sqlite, darwin, fixDarwinDylibNames, buildPackages, ninja
> +{ stdenv, fetchurl, nspr, perl, zlib
> +, sqlite, ninja
> +, darwin, fixDarwinDylibNames, buildPackages
> +, useP11kit ? true, p11-kit ? null

Is there an RFC or docs that recommends against asserts for optional dependencies?
