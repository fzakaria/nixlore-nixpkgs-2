From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile 0.14.7
Date: Fri, 16 Dec 2022 09:31:11 +0000
Message-ID: <206284.rc1050538599@nixpkgs.nixlore.dev>
In-Reply-To: <206284.rc1050535903@nixpkgs.nixlore.dev>
References: <206284@nixpkgs.nixlore.dev> <206284.rc1050535903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206284#discussion_r1050538599
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -65,13 +65,12 @@ stdenv.mkDerivation rec {
>      harfbuzz
>      icu
>      fontconfig
> +    libarchive
>      libiconv
> +    poppler_utils

Also, `libarchive` should be present in the file's function arguments at the beginning - that's what makes ofborg's evaluation fail.
