From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] curl: add patches for CVE-2021-22876, CVE-2021-22890
Date: Sun, 04 Apr 2021 17:28:33 +0000
Message-ID: <118469.c813069441@nixpkgs.nixlore.dev>
In-Reply-To: <118469@nixpkgs.nixlore.dev>
References: <118469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118469#issuecomment-813069441
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118469` at 85378dcb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  738 packages marked as broken and skipped:

- Literate
- OVMF-CSM
- acl2
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-13
- agdaPackages.iowa-stdlib
- aldor
- alliance
- ams-lv2
- amsn
- ...

  16642 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EBTKS
- EmptyEpsilon
- LASzip
- LASzip2
- MMA
- NSPlist
- OVMF
- OVMF-secureBoot
- ...

  35 packages built successfully:

- brotli
- cmake
- curl
- eigen
- gdb
- gtk-doc (gnome2.gtkdoc)
- graphite2
- ilmbase
- imgurbash2
- json_c
- lcms2
- libarchive
- libdevil-nox
- libipt
- libjpeg (libjpeg_turbo)
- libmicrohttpd
- libmng
- libtiff
- libwebp
- lua51Packages.luarocks
- luarocks (luaPackages.luarocks)
- luajitPackages.luarocks
- nlohmann_json
- openexr
- poppler_data
- python38Packages.PyStemmer
- python38Packages.cython
- python38Packages.lxml
- python38Packages.pyyaml
- python38Packages.snowballstemmer
- python38Packages.sphinx
- soxr
- vulkan-headers
- woff2
- zstd

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/networking/curl/default.nix:48:5:
```
   |
48 |     ./7.74.0-CVE-2021-22876.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/networking/curl/default.nix:49:5:
```
   |
49 |     ./7.74.0-CVE-2021-22890.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 118469` at 85378dcb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  618 packages marked as broken and skipped:

- Literate
- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-openj9-bin-13
- agdaPackages.iowa-stdlib
- aldor
- aliceml
- alliance
- ...

  18549 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EBTKS
- EmptyEpsilon
- LASzip
- LASzip2
- MMA
- NSPlist
- OVMF
- OVMF-CSM
- ...

  38 packages built successfully:

- _0x0
- brotli
- cmake
- curl
- eigen
- gdb
- gtk-doc (gnome2.gtkdoc)
- graphite2
- ilmbase
- json_c
- lcms2
- libarchive
- libcbor
- libdevil-nox
- libipt
- libjpeg (libjpeg_turbo)
- libmicrohttpd
- libmng
- libtiff
- libwebp
- lua51Packages.luarocks
- luarocks (luaPackages.luarocks)
- lua53Packages.luarocks
- luajitPackages.luarocks
- openexr
- poppler_data
- python38Packages.PyStemmer
- python38Packages.cython
- python38Packages.lxml
- python38Packages.pyaml
- python38Packages.pyyaml
- python38Packages.snowballstemmer
- python38Packages.sphinx
- soxr
- vulkan-headers
- webos.cmake-modules
- woff2
- zstd

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/networking/curl/default.nix:48:5:
```
   |
48 |     ./7.74.0-CVE-2021-22876.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/networking/curl/default.nix:49:5:
```
   |
49 |     ./7.74.0-CVE-2021-22890.patch
   |     ^
```
