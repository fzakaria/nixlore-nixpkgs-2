From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecl: 20.4.24 -> 21.2.1, enable Darwin
Date: Thu, 11 Feb 2021 20:54:28 +0000
Message-ID: <112718.rc574819905@nixpkgs.nixlore.dev>
In-Reply-To: <112718.rc574614926@nixpkgs.nixlore.dev>
References: <112718@nixpkgs.nixlore.dev> <112718.rc574614926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112718#discussion_r574819905
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ecl/default.nix b/pkgs/development/compilers/ecl/default.nix
> @@ -36,38 +36,12 @@ stdenv.mkDerivation {
> [...]
> -    (fetchurl {
> -      name = "ECL_WITH_LISP_FPE.patch";
> -      url = "https://git.sagemath.org/sage.git/plain/build/pkgs/ecl/patches/ECL_WITH_LISP_FPE.patch?h=9.2";
> -      sha256 = "0b194613avcmzr1k9gq725z41wdkg5rsa0q21kdw050iqpprcj1c";
> -    })
> -
>      # https://gitlab.com/embeddable-common-lisp/ecl/-/merge_requests/1
>      (fetchurl {

Sure, I can potentially clean up that pre-existing stylistic mistake along the way.
