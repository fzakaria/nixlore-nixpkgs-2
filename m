From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Sun, 19 Nov 2023 19:23:45 +0000
Message-ID: <186462.rc1398479603@nixpkgs.nixlore.dev>
In-Reply-To: <186462.rc1397107529@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.rc1397107529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r1398479603
X-GitHub-Login: apraga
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

I've added a small comment in the new version. Is that enough ?
