From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 19 Oct 2021 09:38:41 +0000
Message-ID: <141883.rc731680979@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc731590794@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc731590794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r731680979
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -42,15 +66,50 @@ stdenv.mkDerivation {
> [...]
>      # Text rendering
>      harfbuzz icu
>  
>      # Image formats
>      libjpeg libpng
>      pcre2
> -  ] ++ (
> +    pcre

we need `pcre` for `glib-2.0` and `pcre2` for `qtbase`

~~but im not sure if we need `glib-2.0`~~
we need `glib-2.0` for `qtbase`
