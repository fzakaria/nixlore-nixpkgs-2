From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: add skin support
Date: Thu, 14 Jan 2021 22:02:13 +0000
Message-ID: <109235.rc557727204@nixpkgs.nixlore.dev>
In-Reply-To: <109235.rc557609038@nixpkgs.nixlore.dev>
References: <109235@nixpkgs.nixlore.dev> <109235.rc557609038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109235#discussion_r557727204
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
> @@ -11,6 +11,7 @@
>  , onlyLibVLC ? false
>  , withQt5 ? true, qtbase ? null, qtsvg ? null, qtx11extras ? null, wrapQtAppsHook ? null
>  , jackSupport ? false
> +, skins2Support ? true, freetype ? null

In this case, I was doing like the withQt5 example

If the package for some reason doesn't exist no problem if that flag is turned off.
