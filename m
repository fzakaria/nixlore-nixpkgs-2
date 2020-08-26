From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coolreader: init at 3.2.45
Date: Wed, 26 Aug 2020 15:25:07 +0000
Message-ID: <95923.rc477387986@nixpkgs.nixlore.dev>
In-Reply-To: <95923.rc474905052@nixpkgs.nixlore.dev>
References: <95923@nixpkgs.nixlore.dev> <95923.rc474905052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95923#discussion_r477387986
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libunibreak/default.nix b/pkgs/development/libraries/libunibreak/default.nix
> @@ -1,17 +1,21 @@
> [...]
> -  src = fetchurl {
> -    url = "mirror://sourceforge/vimgadgets/libunibreak/${version}/${pname}-${version}.tar.gz";
> -    sha256 = "02657l426bk5d8h42b9ixxy1clc50mx4bzwg02nkdhs09wqw32wn";
> +  src = fetchFromGitHub {
> +    owner = "adah1972";
> +    repo = pname;
> +    rev = "libunibreak_4_3";
> +    sha256 = "19g3ixs1ycisfdnzd8v7j5r49h0x0hshchk9qwlz4i0mjv825plx";

Oops, apparently ofborg didn't catch this because it had already cached the download... Fixed in 2446a98e33590c6d096ce7ece305a186b89d5966
