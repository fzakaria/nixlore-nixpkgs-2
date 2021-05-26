From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpra: Add NVENC support
Date: Wed, 26 May 2021 01:18:57 +0000
Message-ID: <124335.rc639336128@nixpkgs.nixlore.dev>
In-Reply-To: <124335.patch.80e86f8871e3@nixpkgs.nixlore.dev>
References: <124335@nixpkgs.nixlore.dev> <124335.patch.80e86f8871e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124335#discussion_r639336128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
> @@ -1,12 +1,13 @@
> [...]
> -, substituteAll, python3, pkg-config, writeText
> +, substituteAll, python3, pkg-config, runCommand, writeText
>  , xorg, gtk3, glib, pango, cairo, gdk-pixbuf, atk, pandoc
>  , wrapGAppsHook, xorgserver, getopt, xauth, util-linux, which
>  , ffmpeg, x264, libvpx, libwebp, x265, librsvg
>  , libfakeXinerama
>  , gst_all_1, pulseaudio, gobject-introspection
> +, withNvenc ? false, cudatoolkit ? null, nv-codec-headers-10 ? null, nvidia_x11 ? null

```suggestion
, withNvenc ? false, cudatoolkit, nv-codec-headers-10, nvidia_x11
```
