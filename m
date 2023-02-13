From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: More meta pkg config modules
Date: Mon, 13 Feb 2023 18:47:04 +0000
Message-ID: <216096.rc1104888588@nixpkgs.nixlore.dev>
In-Reply-To: <216096.rc1104839701@nixpkgs.nixlore.dev>
References: <216096@nixpkgs.nixlore.dev> <216096.rc1104839701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216096#discussion_r1104888588
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -671,7 +677,8 @@ stdenv.mkDerivation rec {
>        ++ optional withGPL gpl2Plus
>        ++ optional withGPLv3 gpl3Plus
>        ++ optional withUnfree unfreeRedistributable;
> +    pkgConfigModules = [ "libavutil" ];

"CUDA for the win --- I mean for the Windows" :joy:
