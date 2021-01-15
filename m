From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: add skin support
Date: Fri, 15 Jan 2021 16:41:44 +0000
Message-ID: <109235.rc558428095@nixpkgs.nixlore.dev>
In-Reply-To: <109235.rc557609038@nixpkgs.nixlore.dev>
References: <109235@nixpkgs.nixlore.dev> <109235.rc557609038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109235#discussion_r558428095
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

So delete all the "? null" here?
