From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GNOME Updates
Date: Mon, 15 Nov 2021 05:30:59 +0000
Message-ID: <146078.rc749014707@nixpkgs.nixlore.dev>
In-Reply-To: <146078.patch.b3139e4e9e49@nixpkgs.nixlore.dev>
References: <146078@nixpkgs.nixlore.dev> <146078.patch.b3139e4e9e49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146078#discussion_r749014707
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/sysprof/default.nix b/pkgs/development/tools/profiling/sysprof/default.nix
> @@ -22,23 +21,15 @@
> [...]
> -  patches = [
> -    # Fix missing unistd.h include.
> -    (fetchpatch {
> -      url = "https://gitlab.gnome.org/GNOME/sysprof/commit/b113c89af1de2f87589175795a197f6384852a78.patch";
> -      sha256 = "3Q8d6IZYNJl/vbyzRgoRR2sdl4aRkbcKPeVjSSqxb98=";
> -    })
> -  ];
> -

Part of 3.42.1
