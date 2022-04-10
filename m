From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils-unwrapped-all-targets: init at 2.38
Date: Sun, 10 Apr 2022 14:45:08 +0000
Message-ID: <168106.rc846790578@nixpkgs.nixlore.dev>
In-Reply-To: <168106.rc846782744@nixpkgs.nixlore.dev>
References: <168106@nixpkgs.nixlore.dev> <168106.rc846782744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168106#discussion_r846790578
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbfd/default.nix b/pkgs/development/libraries/libbfd/default.nix
> @@ -9,12 +9,11 @@ stdenv.mkDerivation {
> [...]
> +  #   https://github.com/NixOS/nixpkgs/issues/82792
>    patches = binutils-unwrapped.patches ++ [
>      ../../tools/misc/binutils/build-components-separately.patch
> -    (fetchpatch {
> -      url = "https://raw.githubusercontent.com/mxe/mxe/e1d4c144ee1994f70f86cf7fd8168fe69bd629c6/src/bfd-1-disable-subdir-doc.patch";
> -      sha256 = "0pzb3i74d1r7lhjan376h59a7kirw15j7swwm8pz3zy9lkdqkj6q";
> -    })
> +    ./bfd-1-disable-subdir-doc.patch

I see something in the issue. Checking.
