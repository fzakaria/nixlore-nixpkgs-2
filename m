From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.38-23 -> 2.38-27
Date: Wed, 04 Oct 2023 13:50:25 +0000
Message-ID: <258972.rc1345833150@nixpkgs.nixlore.dev>
In-Reply-To: <258972.rc1345826502@nixpkgs.nixlore.dev>
References: <258972@nixpkgs.nixlore.dev> <258972.rc1345826502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258972#discussion_r1345833150
X-GitHub-Login: Ma27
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

Already fixed that locally while reviewing (same for the 23.05 variant), just pushed it to this branch %)
