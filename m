From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrains applications/products installed using JetBrains Toolbox won't start
Date: Wed, 20 Mar 2024 09:51:22 +0000
Message-ID: <240444.c2009157318@nixpkgs.nixlore.dev>
In-Reply-To: <240444@nixpkgs.nixlore.dev>
References: <240444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240444#issuecomment-2009157318
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can try with all appimage packages as defined in
> 
> https://github.com/NixOS/nixpkgs/blob/3030f185ba6a4bf4f18b87f345f104e6a6961f34/pkgs/build-support/appimage/default.nix#L95-L212
> 
> e.g.
> 
> ```nix
>     programs.nix-ld.libraries = with pkgs; [
>       SDL
>       SDL2
>       SDL2_image
>       SDL2_mixer
>       SDL2_ttf
>       SDL_image
>       SDL_mixer
>       SDL_ttf
>       alsa-lib
>       at-spi2-atk
>       at-spi2-core
>       atk
>       bzip2
>       cairo
>       cups
>       curlWithGnuTls
>       dbus
>       dbus-glib
>       desktop-file-utils
>       e2fsprogs
>       expat
>       flac
>       fontconfig
>       freeglut
>       freetype
>       fribidi
>       fuse
>       fuse3
>       gdk-pixbuf
>       glew110
>       glib
>       gmp
>       gst_all_1.gst-plugins-base
>       gst_all_1.gst-plugins-ugly
>       gst_all_1.gstreamer
>       gtk2
>       harfbuzz
>       icu
>       keyutils.lib
>       libGL
>       libGLU
>       libappindicator-gtk2
>       libcaca
>       libcanberra
>       libcap
>       libclang.lib
>       libdbusmenu
>       libdrm
>       libgcrypt
>       libgpg-error
>       libidn
>       libjack2
>       libjpeg
>       libmikmod
>       libogg
>       libpng12
>       libpulseaudio
>       librsvg
>       libsamplerate
>       libthai
>       libtheora
>       libtiff
>       libudev0-shim
>       libusb1
>       libuuid
>       libvdpau
>       libvorbis
>       libvpx
>       libxcrypt-legacy
>       libxkbcommon
>       libxml2
>       mesa
>       nspr
>       nss
>       openssl
>       p11-kit
>       pango
>       pixman
>       python3
>       speex
>       stdenv.cc.cc
>       tbb
>       udev
>       vulkan-loader
>       wayland
>       xorg.libICE
>       xorg.libSM
>       xorg.libX11
>       xorg.libXScrnSaver
>       xorg.libXcomposite
>       xorg.libXcursor
>       xorg.libXdamage
>       xorg.libXext
>       xorg.libXfixes
>       xorg.libXft
>       xorg.libXi
>       xorg.libXinerama
>       xorg.libXmu
>       xorg.libXrandr
>       xorg.libXrender
>       xorg.libXt
>       xorg.libXtst
>       xorg.libXxf86vm
>       xorg.libpciaccess
>       xorg.libxcb
>       xorg.xcbutil
>       xorg.xcbutilimage
>       xorg.xcbutilkeysyms
>       xorg.xcbutilrenderutil
>       xorg.xcbutilwm
>       xorg.xkeyboardconfig
>       xz
>       zlib
>     ];
> ```

I can confirm this works for:

- IntelliJ IDEA Ultimate
- Rider
- RustRover
- WebStorm
