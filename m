From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btanks: python2 -> python3
Date: Thu, 08 Dec 2022 03:07:28 +0000
Message-ID: <205089.rc1042878707@nixpkgs.nixlore.dev>
In-Reply-To: <205089.patch.3193b7c81035@nixpkgs.nixlore.dev>
References: <205089@nixpkgs.nixlore.dev> <205089.patch.3193b7c81035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205089#discussion_r1042878707
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/btanks/default.nix b/pkgs/games/btanks/default.nix
> @@ -32,6 +32,14 @@ stdenv.mkDerivation rec {
>        url = "https://salsa.debian.org/games-team/btanks/raw/master/debian/patches/pow10f.patch";
>        sha256 = "1h45790v2dpdbccfn6lwfgl8782q54i14cz9gpipkaghcka4y0g9";
>      })
> +    (fetchpatch {
> +      url = "https://salsa.debian.org/games-team/btanks/-/raw/debian/0.9.8083-9/debian/patches/python3.patch";
> +      sha256 = "sha256-JpK409Myi8mxQaunmLFKKh1NKvKLXpNHHsDvRee8OoQ=";

```suggestion
      hash = "sha256-JpK409Myi8mxQaunmLFKKh1NKvKLXpNHHsDvRee8OoQ=";
```
