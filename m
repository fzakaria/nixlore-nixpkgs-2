From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.38-23 -> 2.38-27
Date: Wed, 04 Oct 2023 13:46:10 +0000
Message-ID: <258972.rc1345826502@nixpkgs.nixlore.dev>
In-Reply-To: <258972.patch.caa3d9d75d10@nixpkgs.nixlore.dev>
References: <258972@nixpkgs.nixlore.dev> <258972.patch.caa3d9d75d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258972#discussion_r1345826502
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -60,7 +60,7 @@ stdenv.mkDerivation ({
>      [
>        /* No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
>            $ git fetch --all -p && git checkout origin/release/2.38/master && git describe
> -          glibc-2.38-23-g0e1ef6779a
> +          glibc-2.38-27-g750a45a783

I think you should also update the `patchSuffix` above to `-27` unless I am missing some reasoning behind these.
