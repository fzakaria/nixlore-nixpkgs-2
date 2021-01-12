From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: add option to use p11-kit
Date: Tue, 12 Jan 2021 16:06:10 +0000
Message-ID: <96763.rc555889244@nixpkgs.nixlore.dev>
In-Reply-To: <96763.rc555724396@nixpkgs.nixlore.dev>
References: <96763@nixpkgs.nixlore.dev> <96763.rc555724396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96763#discussion_r555889244
X-GitHub-Login: FRidh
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

there is no documented guideline, however, in some cases they have been removed because they broke overriding.
b6187aa5967e4ed33809d2916ef9398d4a9d6af9 #73102
