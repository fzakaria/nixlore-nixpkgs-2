From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: 2.3.2 -> 3.4.1
Date: Thu, 09 Feb 2023 19:08:00 +0000
Message-ID: <204005.rc1101909779@nixpkgs.nixlore.dev>
In-Reply-To: <204005.patch.e4959cfe9788@nixpkgs.nixlore.dev>
References: <204005@nixpkgs.nixlore.dev> <204005.patch.e4959cfe9788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204005#discussion_r1101909779
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
> @@ -1,45 +1,128 @@
> [...]
> +      libglvnd # provides ligbl
> +      xorg.libX11
> +      xorg.libXcursor
> +      glib
> +      gdk-pixbuf
> +      libxml2
> +      zlib
> +      clang

Maybe add `git` here for git based dependencies in the package manager? It could also be behind a feature-flag in the package arguments (but I don't think that's necessary).
