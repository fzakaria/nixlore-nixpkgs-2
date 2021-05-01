From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.qtwebengine: use ffmpeg instead of ffmpeg_3
Date: Sat, 01 May 2021 19:51:03 +0000
Message-ID: <120646.rc624556733@nixpkgs.nixlore.dev>
In-Reply-To: <120646.rc619879077@nixpkgs.nixlore.dev>
References: <120646@nixpkgs.nixlore.dev> <120646.rc619879077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120646#discussion_r624556733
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

> The reported count, though, might be x86_64 only.

That's what I meant.
