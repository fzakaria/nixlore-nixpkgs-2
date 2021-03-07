From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadaver: Fix building with current openssl
Date: Sun, 07 Mar 2021 20:35:38 +0000
Message-ID: <115329.rc589084521@nixpkgs.nixlore.dev>
In-Reply-To: <115329.rc589048772@nixpkgs.nixlore.dev>
References: <115329@nixpkgs.nixlore.dev> <115329.rc589048772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115329#discussion_r589084521
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cadaver/default.nix b/pkgs/tools/networking/cadaver/default.nix
> @@ -14,11 +14,15 @@ stdenv.mkDerivation rec {
>        name = "disable-sslv2.patch";
>        sha256 = "1qx65hv584wdarks51yhd3y38g54affkphm5wz27xiz4nhmbssrr";
>      })
> +    # Cadaver also works with newer versions of neon than stated
> +    # in the configure script
> +    ./configure.patch

Upstream seems to be rather dead last release was in 2009. Thanks for merging.
