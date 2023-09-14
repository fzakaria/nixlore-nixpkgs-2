From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsMusl.connman: fix hash for patch
Date: Thu, 14 Sep 2023 16:44:19 +0000
Message-ID: <255103.rc1326250388@nixpkgs.nixlore.dev>
In-Reply-To: <255103.rc1326230024@nixpkgs.nixlore.dev>
References: <255103@nixpkgs.nixlore.dev> <255103.rc1326230024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255103#discussion_r1326250388
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/connman/connman/default.nix b/pkgs/tools/networking/connman/connman/default.nix
> @@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
>      # Fix Musl build by avoiding a Glibc-only API.
>      (fetchpatch {
>        url = "https://git.alpinelinux.org/aports/plain/community/connman/libresolv.patch?id=e393ea84386878cbde3cccadd36a30396e357d1e";

Good point, I'll change it.
