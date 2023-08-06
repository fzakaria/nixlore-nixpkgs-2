From: "FurstPlattner" <FurstPlattner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] crawl: 0.29 -> 0.30.1
Date: Sun, 06 Aug 2023 05:03:00 +0000
Message-ID: <245227.rc1285153254@nixpkgs.nixlore.dev>
In-Reply-To: <245227.rc1285080111@nixpkgs.nixlore.dev>
References: <245227@nixpkgs.nixlore.dev> <245227.rc1285080111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245227#discussion_r1285153254
X-GitHub-Login: FurstPlattner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crawl/crawl_purify.patch b/pkgs/games/crawl/crawl_purify.patch
> @@ -1,28 +1,21 @@
> [...]
> - #! /bin/sh
> - 
> +@@ -7,7 +7,7 @@
> + # some hard-coded font directories to check. Note: if you are using
> + # font-config with other directories, you don't need to edit this -- that case
> + # is handled by the `fc-list` call below.
>  -FONTDIRS="/usr/share/fonts /usr/local/share/fonts /usr/*/lib/X11/fonts"
>  +FONTDIRS="${fontsPath}/share/fonts"

While I haven't played extensively, all game text I've encountered renders correctly on my machine.

If you mean "Does the weird bash script this is patching do what it is intended to do", then I don't know.
