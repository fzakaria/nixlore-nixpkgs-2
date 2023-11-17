From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Fri, 17 Nov 2023 11:13:38 +0000
Message-ID: <186462.rc1397107529@nixpkgs.nixlore.dev>
In-Reply-To: <186462.patch.75fc8ae0f438@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.patch.75fc8ae0f438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r1397107529
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Bio-BigFile/default.nix b/pkgs/development/perl-modules/Bio-BigFile/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +      rev = "v${version}_base";
> +      sha256 = "1455dwzpaq4hyhcqj3fpwgq5a39kp46qarfbr6ms6l2lz583r083";
> +    };
> +
> +    # The first patch is a custom fix  for linking error with zlib.
> +    patches = [
> +      ./kent-utils.patch
> +      (fetchpatch {

I meant in [my previous comment](https://github.com/NixOS/nixpkgs/pull/186462/files#r1350704526), that a comment for this patch is missing.
