From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: More meta pkg config modules
Date: Mon, 13 Feb 2023 08:24:27 +0000
Message-ID: <216096.rc1104127808@nixpkgs.nixlore.dev>
In-Reply-To: <216096.patch.fd34bbb0adcc@nixpkgs.nixlore.dev>
References: <216096@nixpkgs.nixlore.dev> <216096.patch.fd34bbb0adcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216096#discussion_r1104127808
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/icu/base.nix b/pkgs/development/libraries/icu/base.nix
> @@ -2,6 +2,7 @@
>  { stdenv, lib, fetchurl, fixDarwinDylibNames
>    # Cross-compiled icu4c requires a build-root of a native compile
>  , buildRootOnly ? false, nativeBuildRoot
> +, testers
>  }:

This function isn't callPackage'd, resulting in an eval error
