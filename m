From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Use ffmpeg-headless where applicable.
Date: Mon, 07 Nov 2022 14:05:18 +0000
Message-ID: <197304.rc1015462995@nixpkgs.nixlore.dev>
In-Reply-To: <197304.rc1015436571@nixpkgs.nixlore.dev>
References: <197304@nixpkgs.nixlore.dev> <197304.rc1015436571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197304#discussion_r1015462995
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpegthumbnailer/default.nix b/pkgs/development/libraries/ffmpegthumbnailer/default.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
>          This thumbnailer was designed to be as fast and lightweight as possible.
>          The only dependencies are ffmpeg and libpng.
>      ";
> -    platforms = platforms.linux;
> +    platforms = platforms.all;

Ah, cool, I will fix that up.
