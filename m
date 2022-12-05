From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scryer-prolog: 0.9.0 -> 0.9.1
Date: Mon, 05 Dec 2022 17:15:53 +0000
Message-ID: <201054.rc1039871362@nixpkgs.nixlore.dev>
In-Reply-To: <201054.rc1039463185@nixpkgs.nixlore.dev>
References: <201054@nixpkgs.nixlore.dev> <201054.rc1039463185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201054#discussion_r1039871362
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scryer-prolog/default.nix b/pkgs/development/compilers/scryer-prolog/default.nix
> @@ -13,30 +13,21 @@
> [...]
>    cargoPatches = [
>      # Use system openssl, gmp, mpc and mpfr.
>      ./cargo.patch
> -
> -    ./fix-tests.patch
> -
> -    # Avoid testing failing with "couldn't save history"
> -    (fetchpatch {

Done, thanks for catching that.
