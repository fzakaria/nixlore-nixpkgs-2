From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/development/libraries/qt-5/modules/qtwebengine.nix
Date: Thu, 09 Mar 2023 10:04:17 +0000
Message-ID: <220319.patch.4c1481dfbb1a@nixpkgs.nixlore.dev>
In-Reply-To: <220319@nixpkgs.nixlore.dev>
References: <220319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220319/commits/4c1481dfbb1a4b186d0729da624ec5729315acc1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 11dc402b319c..ae9d081231ac 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -31,8 +31,8 @@
 
 let
   # qtwebengine expects to find an executable in $PATH which runs on
-  # the build platform yet knows about the host `.pc` files.  Most
-  # configury allows setting $PKG_CONFIG to point to an
+  # the build platform yet knows about the host `.pc` files.
+  # Most configury allows setting $PKG_CONFIG to point to an
   # arbitrarily-named script which serves this purpose; however QT
   # insists that it is named `pkg-config` with no target prefix.  So
   # we re-wrap the host platform's pkg-config.
