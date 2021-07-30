From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: add srt support
Date: Fri, 30 Jul 2021 18:54:06 +0000
Message-ID: <131866.rc680156493@nixpkgs.nixlore.dev>
In-Reply-To: <131866.rc678942122@nixpkgs.nixlore.dev>
References: <131866@nixpkgs.nixlore.dev> <131866.rc678942122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131866#discussion_r680156493
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
> @@ -14,6 +14,7 @@
>  , skins2Support ? !onlyLibVLC, freetype
>  , removeReferencesTo
>  , chromecastSupport ? true, protobuf, libmicrodns
> +, srtSupport ? true, srt

Also, SRT is becoming more and more popular and is a solid replacement for RTMP. Thanks, I would've also suggested this.
