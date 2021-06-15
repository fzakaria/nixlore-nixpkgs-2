From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Flowblade
Date: Tue, 15 Jun 2021 01:33:26 +0000
Message-ID: <126569.rc651383338@nixpkgs.nixlore.dev>
In-Reply-To: <126569.patch.2ec8590e1957@nixpkgs.nixlore.dev>
References: <126569@nixpkgs.nixlore.dev> <126569.patch.2ec8590e1957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126569#discussion_r651383338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mlt/default.nix b/pkgs/development/libraries/mlt/default.nix
> @@ -2,6 +2,8 @@
>  , SDL, ffmpeg, frei0r, libjack2, libdv, libsamplerate, libexif
>  , libvorbis, libxml2, movit, pkg-config, sox, fftw, opencv4, SDL2
>  , gtk2, genericUpdater, common-updater-scripts, libebur128
> +, jack2, ladspa-sdk, swig, which, ncurses
> +, enablePython ? false, python ? null

```suggestion
, enablePython ? false, python
```
