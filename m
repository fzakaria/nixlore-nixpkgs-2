From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Gnome 3.38.4 updates
Date: Fri, 12 Mar 2021 22:46:55 +0000
Message-ID: <116050.rc593492650@nixpkgs.nixlore.dev>
In-Reply-To: <116050.patch.50d6fae3da62@nixpkgs.nixlore.dev>
References: <116050@nixpkgs.nixlore.dev> <116050.patch.50d6fae3da62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116050#discussion_r593492650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-control-center/default.nix b/pkgs/desktops/gnome-3/core/gnome-control-center/default.nix
> @@ -151,22 +151,6 @@ stdenv.mkDerivation rec {
> [...]
> -      sha256 = "GffsSU/uNS0Fg2lXbOuD/BrWBT4D2VKgWNGifG0FBUw=";
> -    })
> -    (fetchpatch {
> -      url = "https://gitlab.gnome.org/GNOME/gnome-control-center/commit/64686cfee330849945f6ff4dcc43393eb1a6e59c.patch";
> -      sha256 = "4VJU0q6qOtGzd/hmDncckInfEjCkC8+lXmDgxwc4VJU=";
> -    })
> -    # https://gitlab.gnome.org/GNOME/gnome-control-center/-/issues/1173
> -    (fetchpatch {

Please remove fetchpatch from inputs.
