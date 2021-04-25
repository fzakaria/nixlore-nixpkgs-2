From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.qtwebengine: use ffmpeg instead of ffmpeg_3
Date: Sun, 25 Apr 2021 21:13:30 +0000
Message-ID: <120646.rc619879077@nixpkgs.nixlore.dev>
In-Reply-To: <120646.patch.6ba83717fed9@nixpkgs.nixlore.dev>
References: <120646@nixpkgs.nixlore.dev> <120646.patch.6ba83717fed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120646#discussion_r619879077
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -159,7 +159,7 @@ qtModule {
>  
>      libevent
>    ] ++ optionals (stdenv.hostPlatform.isAarch32 || stdenv.hostPlatform.isAarch64) [
> -    ffmpeg_3
> +    ffmpeg

Does anyone know why this is only used on ARM?
Do we use a bundled Ffmpeg on other platforms? If so, we shouldn't.
