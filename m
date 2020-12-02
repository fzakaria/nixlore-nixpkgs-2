From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 8.9 -> 9.2
Date: Wed, 02 Dec 2020 01:06:13 +0000
Message-ID: <105615.rc533826799@nixpkgs.nixlore.dev>
In-Reply-To: <105615.rc533747384@nixpkgs.nixlore.dev>
References: <105615@nixpkgs.nixlore.dev> <105615.rc533747384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105615#discussion_r533826799
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ecl/default.nix b/pkgs/development/compilers/ecl/default.nix
> @@ -36,6 +36,17 @@ stdenv.mkDerivation {
>    };
>  
>    patches = [
> +    # https://git.sagemath.org/sage.git/tree/build/pkgs/ecl/patches/ECL_WITH_LISP_FPE.patch?id=f82c716fdf9c6e91a07166d36b6329a15ecfb41d

Don't worry! I thought about that (it was done like this before), but the patches are plain files committed to Sage's repository, they are not dynamically generated. Does fetchpatch still provide an advantage in this case?
