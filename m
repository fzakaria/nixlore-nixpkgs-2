From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: add patches for CVE-2021-22876, CVE-2021-22890
Date: Fri, 02 Apr 2021 21:37:06 +0000
Message-ID: <118343.c812726137@nixpkgs.nixlore.dev>
In-Reply-To: <118343@nixpkgs.nixlore.dev>
References: <118343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118343#issuecomment-812726137
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118343` at 68082695 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  853 packages marked as broken and skipped:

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

  20278 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- LAStools
- LASzip
- LASzip2
- Literate
- MIDIVisualizer
- ...

  49 packages built successfully:

- brotli
- checkSSLCert
- cmake
- curl
- curlMinimal
- dehydrated
- eigen
- gdb
- gi-docgen
- gtk-doc (gnome2.gtkdoc)
- graphite2
- ilmbase
- json_c
- lcms2
- libcbor
- libdevil-nox
- libipt
- libjpeg (libjpeg_turbo)
- libmicrohttpd (libmicrohttpd_0_9_71)
- libmng
- libstemmer
- libtiff
- libwebp
- llvmPackages_11.libunwind (llvmPackages_latest.libunwind)
- lua51Packages.luarocks
- luajitPackages.luarocks
- nlohmann_json
- openexr
- passExtensions.pass-checkup
- poppler_data
- python38Packages.PyStemmer
- python38Packages.cython
- python38Packages.ddt
- python38Packages.et_xmlfile
- python38Packages.lxml
- python38Packages.markdown
- python38Packages.pydocstyle
- python38Packages.pylama
- python38Packages.pyyaml
- python38Packages.snowballstemmer
- python38Packages.sphinx
- rubyPackages_3_0.ethon
- rubyPackages_3_0.patron
- rubyPackages_3_0.typhoeus
- soxr
- volk
- vulkan-headers
- woff2
- zeromq (zeromq4)

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/networking/curl/default.nix:49:5:
```
   |
49 |     ./7.74.0-CVE-2021-22876.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/networking/curl/default.nix:50:5:
```
   |
50 |     ./7.74.0-CVE-2021-22890.patch
   |     ^
```
