From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Sun, 06 Sep 2020 16:13:49 +0000
Message-ID: <97256.rc484087845@nixpkgs.nixlore.dev>
In-Reply-To: <97256.patch.dd8233b72d07@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev> <97256.patch.dd8233b72d07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r484087845
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix b/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
> @@ -34,24 +35,25 @@
> [...]
>  
>    nativeBuildInputs = [
>      pkgconfig
> -    autoreconfHook
>      wrapGAppsHook
>      gettext
>      intltool
>      dbus # for configure.ac

for `meson.build`
