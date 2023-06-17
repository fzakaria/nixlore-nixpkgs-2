From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add cctv-viewer application
Date: Sat, 17 Jun 2023 12:51:29 +0000
Message-ID: <235013.rc1233040879@nixpkgs.nixlore.dev>
In-Reply-To: <235013.patch.6d1cd33daacf@nixpkgs.nixlore.dev>
References: <235013@nixpkgs.nixlore.dev> <235013.patch.6d1cd33daacf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235013#discussion_r1233040879
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/cctv-viewer/default.nix b/pkgs/applications/video/cctv-viewer/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    ffmpeg_4
> +    qtbase
> +    qtmultimedia
> +    qttools
> +  ];
> +
> +  desktopItems = [
> +    (makeDesktopItem {

Maybe use https://github.com/iEvgeny/cctv-viewer/blob/master/cctv-viewer.desktop
