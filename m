From: "lxwntr" <lxwntr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ventoy-bin: 1.0.51 -> 1.0.56
Date: Fri, 15 Oct 2021 09:49:39 +0000
Message-ID: <141616.rc729680566@nixpkgs.nixlore.dev>
In-Reply-To: <141616.rc729413533@nixpkgs.nixlore.dev>
References: <141616@nixpkgs.nixlore.dev> <141616.rc729413533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141616#discussion_r729680566
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
> @@ -1,24 +1,41 @@
>  { lib, stdenv, fetchurl, fetchpatch
>  , autoPatchelfHook, makeWrapper
>  , hexdump, exfat, dosfstools, e2fsprogs, xz, util-linux, bash, parted
> +, withGtk2 ? true, gtk2 ? null, gnome2 ? null
> +, withGtk3 ? true, gtk3 ? null
> +, withQt5 ? true, qt5 ? null

Gtk2 removed, Qt5 defaults to false.
Tested on Fedora+Nix and NixOS.
