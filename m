From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] test
Date: Sun, 26 Sep 2021 08:12:52 +0000
Message-ID: <139510.patch.87c7790c2dbd@nixpkgs.nixlore.dev>
In-Reply-To: <139510@nixpkgs.nixlore.dev>
References: <139510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139510/commits/87c7790c2dbd96a0e00a44df091feb39d65e568a
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/agda-packages.nix       |     7 +-
 pkgs/top-level/aliases.nix             |    25 +-
 pkgs/top-level/all-packages.nix        | 32892 +++++++++++++++++++++++
 pkgs/top-level/coq-packages.nix        |     2 -
 pkgs/top-level/emscripten-packages.nix |    41 +-
 pkgs/top-level/haskell-packages.nix    |    37 +-
 pkgs/top-level/linux-kernels.nix       |    12 +-
 pkgs/top-level/lua-packages.nix        |    20 +-
 pkgs/top-level/metrics.nix             |     7 +-
 pkgs/top-level/ocaml-packages.nix      |    68 +-
 pkgs/top-level/perl-packages.nix       |   632 +-
 pkgs/top-level/php-packages.nix        |     2 -
 pkgs/top-level/python-aliases.nix      |     3 -
 pkgs/top-level/python-packages.nix     |   185 +-
 pkgs/top-level/python2-packages.nix    |     4 +
 pkgs/top-level/qt5-packages.nix        |    20 +-
 pkgs/top-level/release-cross.nix       |     3 -
 pkgs/top-level/release-haskell.nix     |    58 +-
 pkgs/top-level/release-r.nix           |    13 -
 pkgs/top-level/release.nix             |     1 -
 pkgs/top-level/ruby-packages.nix       |    85 +-
 pkgs/top-level/wine-packages.nix       |     1 -
 22 files changed, 33074 insertions(+), 1044 deletions(-)
 create mode 100644 pkgs/top-level/all-packages.nix
 delete mode 100644 pkgs/top-level/release-r.nix

[nixlore: this patch is 1226770 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
diff --git a/pkgs/top-level/release-r.nix b/pkgs/top-level/release-r.nix
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
diff --git a/pkgs/top-level/wine-packages.nix b/pkgs/top-level/wine-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/87c7790c2dbd96a0e00a44df091feb39d65e568a.patch
