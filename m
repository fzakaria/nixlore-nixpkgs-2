From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.WWWCurl: fix build
Date: Thu, 16 Jul 2020 03:23:57 +0000
Message-ID: <93185.rc455486802@nixpkgs.nixlore.dev>
In-Reply-To: <93185.patch.a05489fb900b@nixpkgs.nixlore.dev>
References: <93185@nixpkgs.nixlore.dev> <93185.patch.a05489fb900b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93185#discussion_r455486802
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -21324,16 +21324,16 @@ let
>        url = "mirror://cpan/authors/id/S/SZ/SZBALINT/WWW-Curl-4.17.tar.gz";
>        sha256 = "1fmp9aib1kaps9vhs4dwxn7b15kgnlz9f714bxvqsd1j1q8spzsj";
>      };
> -    patches = [ ../development/perl-modules/WWW-Curl-4.17-Skip-preprocessor-symbol-only-CURL_STRICTER.patch ];

Hold on, this patch needs to be removed from the nixpkgs tree.
