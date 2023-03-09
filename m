From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbacktrace: Add support for NIX_DEBUG_INFO_DIRS
Date: Thu, 09 Mar 2023 14:11:51 +0000
Message-ID: <207611.rc1131084704@nixpkgs.nixlore.dev>
In-Reply-To: <207611.rc1129398228@nixpkgs.nixlore.dev>
References: <207611@nixpkgs.nixlore.dev> <207611.rc1129398228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207611#discussion_r1131084704
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbacktrace/default.nix b/pkgs/development/libraries/libbacktrace/default.nix
> @@ -1,22 +1,52 @@
> [...]
> -let
> -  yesno = b: if b then "yes" else "no";
> -in stdenv.mkDerivation rec {
> +
> +stdenv.mkDerivation {
>    pname = "libbacktrace";
> -  version = "2020-05-13";
> +  version = "unstable-2022-12-16";

I think what I'm saying is that this is (notionally) a release.  The [initial release](https://github.com/ianlancetaylor/libbacktrace/commit/051ecb46f84de6469f67f1731086a2961a4d2661) in that repository is release 1.0, and all commits on top of it are (unhelpfully named) patch versions of that release.
