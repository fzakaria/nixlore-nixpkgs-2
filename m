From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: add skin support
Date: Thu, 14 Jan 2021 22:03:24 +0000
Message-ID: <109235.rc557727785@nixpkgs.nixlore.dev>
In-Reply-To: <109235.rc557609070@nixpkgs.nixlore.dev>
References: <109235@nixpkgs.nixlore.dev> <109235.rc557609070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109235#discussion_r557727785
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
> @@ -22,6 +23,7 @@
>  with stdenv.lib;
>  
>  assert (withQt5 -> qtbase != null && qtsvg != null && qtx11extras != null && wrapQtAppsHook != null);
> +assert (skins2Support -> freetype != null);

This is a check for the above, if the package doesn't exist fine but only if that flag is disabled.
