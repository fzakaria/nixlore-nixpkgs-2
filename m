From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecl: 20.4.24 -> 21.2.1, enable Darwin
Date: Fri, 12 Feb 2021 01:58:40 +0000
Message-ID: <112718.rc574948995@nixpkgs.nixlore.dev>
In-Reply-To: <112718.rc574905105@nixpkgs.nixlore.dev>
References: <112718@nixpkgs.nixlore.dev> <112718.rc574905105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112718#discussion_r574948995
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ecl/default.nix b/pkgs/development/compilers/ecl/default.nix
> @@ -36,38 +36,12 @@ stdenv.mkDerivation {
> [...]
> -    })
> -
>      # https://gitlab.com/embeddable-common-lisp/ecl/-/merge_requests/1
> -    (fetchurl {
> +    (fetchpatch {
>        name = "write_error.patch";
>        url = "https://git.sagemath.org/sage.git/plain/build/pkgs/ecl/patches/write_error.patch?h=9.2";
>        sha256 = "1lvdvh77blnxp0zbd27dsbq1ljkb5qblabf1illszn4j7qgq88fh";

Good call, fixed now, thanks.
