From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: 4.3 -> 4.4
Date: Tue, 24 Aug 2021 21:42:10 +0000
Message-ID: <135527.rc695237306@nixpkgs.nixlore.dev>
In-Reply-To: <135527.patch.b2210a9f74d0@nixpkgs.nixlore.dev>
References: <135527@nixpkgs.nixlore.dev> <135527.patch.b2210a9f74d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135527#discussion_r695237306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
> @@ -35,16 +35,17 @@ let ccache = stdenv.mkDerivation rec {
>        src = ./force-objdump-on-darwin.patch;
>        objdump = "${binutils.bintools}/bin/objdump";
>      })
> -    # Fix clang C++ modules test (remove in next release)
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
