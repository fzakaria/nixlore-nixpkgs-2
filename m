From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: More meta pkg config modules
Date: Mon, 13 Feb 2023 17:56:44 +0000
Message-ID: <216096.rc1104839701@nixpkgs.nixlore.dev>
In-Reply-To: <216096.patch.796313656cd9@nixpkgs.nixlore.dev>
References: <216096@nixpkgs.nixlore.dev> <216096.patch.796313656cd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216096#discussion_r1104839701
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -671,7 +677,8 @@ stdenv.mkDerivation rec {
>        ++ optional withGPL gpl2Plus
>        ++ optional withGPLv3 gpl3Plus
>        ++ optional withUnfree unfreeRedistributable;
> +    pkgConfigModules = [ "libavutil" ];

pkg-config? [no problem!](https://www.youtube.com/watch?v=9kaIXkImCAM)

Also `libavutil` - what? - and ok then.
