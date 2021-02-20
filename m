From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotatogram-desktop: 1.2 -> 1.3.5
Date: Sat, 20 Feb 2021 19:26:56 +0000
Message-ID: <113813.rc579698033@nixpkgs.nixlore.dev>
In-Reply-To: <113813.patch.0226cf06f1a1@nixpkgs.nixlore.dev>
References: <113813@nixpkgs.nixlore.dev> <113813.patch.0226cf06f1a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113813#discussion_r579698033
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
> @@ -1,38 +1,42 @@
>  { mkDerivation, lib, fetchFromGitHub, pkg-config, python3, cmake, ninja
>  , qtbase, qtimageformats, libdbusmenu, hunspell, xdg-utils, ffmpeg_3, openalSoft
> -, lzma, lz4, xxHash, zlib, minizip, openssl, libtgvoip, microsoft_gsl, tl-expected

Doesn't seem to be used with `-DDESKTOP_APP_USE_PACKAGED_GSL=OFF` (BTW, it doesn't build without this flag).
