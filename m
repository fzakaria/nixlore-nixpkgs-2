From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.9.10_=E2=86=92_2.9.12?=
Date: Thu, 13 May 2021 19:30:10 +0000
Message-ID: <122851.c840782796@nixpkgs.nixlore.dev>
In-Reply-To: <122851@nixpkgs.nixlore.dev>
References: <122851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122851#issuecomment-840782796
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122851` at d4076c9d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1420 packages marked as broken and skipped:

- Literate
- OVMF-CSM
- acl2
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- agdaPackages.iowa-stdlib
- aldor
- alliance
- ...

  19965 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- LAStools
- LASzip
- LASzip2
- MACS2
- ...

  79 packages built successfully:

- asciidoc
- brotli
- cmake
- curl
- dav1d
- docbook2x
- e2fsprogs
- eigen
- epoxy
- eweb
- fribidi
- giflib
- glpng
- gnu-efi
- graphite2
- ilmbase
- itstool
- json_c
- kmod
- lcms2
- libarchive
- libglvnd
- libipt
- libjpeg (libjpeg_turbo)
- libmicrodns
- libmng
- libstemmer
- libsysprof-capture
- libtiff
- libuuid (util-linuxMinimal)
- libvdpau
- lua51Packages.luarocks
- luajitPackages.basexx
- luajitPackages.luarocks
- mobile-broadband-provider-info
- ninja
- nlohmann_json
- opensp
- pciutils
- poppler_data
- python38Packages.libxml2
- python38Packages.libxslt
- rlottie
- sollya
- soxr
- su
- vulkan-headers
- woff2
- xhtml1
- xkeyboard_config (xorg.xkeyboardconfig)
- xmlto
- xorg.libICE
- xorg.libSM
- xorg.libX11
- xorg.libXScrnSaver
- xorg.libXau
- xorg.libXcomposite
- xorg.libXcursor
- xorg.libXdamage
- xorg.libXdmcp
- xorg.libXext
- xorg.libXfixes
- xorg.libXi
- xorg.libXinerama
- xorg.libXrandr
- xorg.libXrender
- xorg.libXt
- xorg.libXtst
- xorg.libXv
- xorg.libXxf86vm
- xorg.libxcb
- xorg.libxshmfence
- xorg.xcbutil
- xorg.xcbutilimage
- xorg.xcbutilkeysyms
- xorg.xcbutilrenderutil
- xorg.xcbutilwm
- xorg.xorgproto
- zeromq (zeromq4)

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/libraries/libxml2/default.nix:1:16:
```
  |
1 | { stdenv, lib, fetchurl, fetchFromGitLab
  |                ^
```
--------

Result of `nixpkgs-review pr 122851` at d4076c9d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1320 packages marked as broken and skipped:

- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- agdaPackages.iowa-stdlib
- ...

  22805 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- LAStools
- LASzip
- LASzip2
- Literate
- ...

  83 packages built successfully:

- asciidoc
- brotli
- cmake
- curl
- dav1d
- docbook2x
- e2fsprogs
- eigen
- epoxy
- fribidi
- giflib
- gnu-efi
- graphite2
- ilmbase
- itstool
- json_c
- kmod
- lcms2
- libGL
- libarchive
- libcbor
- libdrm
- libglvnd
- libipt
- libjpeg (libjpeg_turbo)
- libmicrodns
- libmng
- libstemmer
- libsysprof-capture
- libtiff
- libuuid (util-linuxMinimal)
- libvdpau
- libwebp
- llvmPackages_11.libunwind (llvmPackages_latest.libunwind)
- luarocks (luaPackages.luarocks)
- luajitPackages.luarocks
- mobile-broadband-provider-info
- ninja
- nlohmann_json
- opensp
- pciutils
- poppler_data
- python38Packages.libxml2
- python38Packages.libxslt
- rubyPackages_3_0.loofah
- rubyPackages_3_0.nokogiri
- rubyPackages_3_0.rails-dom-testing
- soxr
- su
- volk
- vulkan-headers
- woff2
- xhtml1
- xkeyboard_config (xorg.xkeyboardconfig)
- xmlto
- xorg.libICE
- xorg.libSM
- xorg.libX11
- xorg.libXScrnSaver
- xorg.libXau
- xorg.libXcomposite
- xorg.libXcursor
- xorg.libXdamage
- xorg.libXdmcp
- xorg.libXext
- xorg.libXfixes
- xorg.libXi
- xorg.libXinerama
- xorg.libXrandr
- xorg.libXrender
- xorg.libXt
- xorg.libXtst
- xorg.libXv
- xorg.libXxf86vm
- xorg.libxcb
- xorg.libxshmfence
- xorg.xcbutil
- xorg.xcbutilimage
- xorg.xcbutilkeysyms
- xorg.xcbutilrenderutil
- xorg.xcbutilwm
- xorg.xorgproto
- zeromq (zeromq4)

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/libraries/libxml2/default.nix:1:16:
```
  |
1 | { stdenv, lib, fetchurl, fetchFromGitLab
  |                ^
```
