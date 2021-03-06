From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi: cleanup
Date: Sat, 06 Mar 2021 22:43:23 +0000
Message-ID: <115158.rc588940557@nixpkgs.nixlore.dev>
In-Reply-To: <115158.rc588408135@nixpkgs.nixlore.dev>
References: <115158@nixpkgs.nixlore.dev> <115158.rc588408135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115158#discussion_r588940557
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/default.nix b/pkgs/applications/video/kodi/default.nix
> @@ -57,41 +57,14 @@ let
> [...]
> -
> -  ffmpeg = kodiDependency rec {
> -    name    = "FFmpeg";
> -    version = "4.3.1";
> -    rev     = "${version}-${rel}-Beta1";
> -    sha256  = "1c5rwlxn6xj501iw7masdv2p6wb9rkmd299lmlkx97sw1kvxvg2w";
> +  ffmpeg = stdenv.mkDerivation rec {
> +    name = "kodi-ffmpeg-4.3.1";

Done.
