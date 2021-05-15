From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{7-12}.compiler-rt: install resource files to DATADIR
Date: Sat, 15 May 2021 14:33:04 +0000
Message-ID: <123103.c841667950@nixpkgs.nixlore.dev>
In-Reply-To: <123103@nixpkgs.nixlore.dev>
References: <123103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123103#issuecomment-841667950
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123103` at 01971cf6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  28 packages marked as broken and skipped:

- clang-sierraHack
- clang-sierraHack-stdenv
- darwin.maloader
- embree
- embree2
- gnome.gnome-documents
- idris2
- intel-compute-runtime
- jucipp
- libsForQt512.discover
- ...

  4 packages failed to build:

- couchdb3 <https://gist.github.com/ccc20e06d98c52f76564bd2b6f8a7507>
- openvpn-auth-ldap <https://gist.github.com/b6ab074437109988563903b1949076d6>
- saw-tools <https://gist.github.com/1f6d05585c415246d4758edc2680faf6>
- sbt-with-scala-native <https://gist.github.com/4913e60bd397055225fff47929e6bd2b>

  363 packages skipped due to time constraints:

- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- almanah
- apostrophe
- appleseed
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- astroid
- ...

  30 packages built successfully:

- clang (clang_7 ,llvmPackages.clang ,llvmPackages.libstdcxxClang ,llvmPackages_7.clang ,llvmPackages_7.libstdcxxClang)
- clangStdenv (gnustep.stdenv ,llvmPackages.stdenv ,llvmPackages_7.stdenv)
- clang_9 (haskellPackages.llvmPackages.clang ,haskellPackages.llvmPackages.libstdcxxClang ,llvmPackages_9.clang ,llvmPackages_9.libstdcxxClang)
- fcitx5-mozc
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-shell-extensions
- gnustep.back
- gnustep.base
- gnustep.gorm
- gnustep.gui
- gnustep.libobjc
- gnustep.make
- gnustep.projectcenter
- gnustep.system_preferences
- llvmPackages_9.stdenv (haskellPackages.llvmPackages.stdenv)
- innernet
- parinfer-rust (kakounePlugins.parinfer-rust)
- kime
- libproxy
- mediatomb
- openshift
- ostree
- python38Packages.johnnycanencrypt
- python38Packages.tumpa
- python39Packages.johnnycanencrypt
- python39Packages.tumpa
- spidermonkey_68
- tests.cc-wrapper-clang (tests.cc-wrapper-clang-7)
- txr
- unar

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
