From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Fri, 24 Sep 2021 22:30:33 +0000
Message-ID: <107056.rc715935305@nixpkgs.nixlore.dev>
In-Reply-To: <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r715935305
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
> @@ -0,0 +1,167 @@
> [...]
> +, readline
> +, ncurses # alt: curses
> +, zlib
> +, gsl
> +, openmp
> +# GraphicsMagick are preferred over ImageMagick
> +# https://github.com/gnudatalanguage/gdl/blob/master/CMakeLists.txt#L600-L601
> +, graphicsmagick # alt: imagemagick

This info is not much useful. The presence of graphicsmagick already suggests by itself it is the preferred choice.
