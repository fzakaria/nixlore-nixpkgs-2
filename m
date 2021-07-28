From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 56.0.0 -> 59.0.0
Date: Wed, 28 Jul 2021 07:04:25 +0000
Message-ID: <130248.rc678030380@nixpkgs.nixlore.dev>
In-Reply-To: <130248.rc671249624@nixpkgs.nixlore.dev>
References: <130248@nixpkgs.nixlore.dev> <130248.rc671249624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130248#discussion_r678030380
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
> @@ -1,69 +1,138 @@
> [...]
>      description = "Cross-platform tools for Matroska";
> -    homepage    = "http://www.bunkus.org/videotools/mkvtoolnix/";
> -    license     = licenses.gpl2Only;
> +    homepage = "https://mkvtoolnix.download/";
> +    license = licenses.gpl2Only;
>      maintainers = with maintainers; [ codyopel rnhmjoj ];
> -    platforms   = platforms.linux
> +    platforms = platforms.linux

Does it work with v56? If this is a regression, it obviously need to be fixed. If v56 doesn't work either, I'm inclined to go ahead and merge.
