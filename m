From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/libraries/qt-5/modules/qtwebengine.nix
Date: Thu, 09 Mar 2023 10:04:18 +0000
Message-ID: <220319.patch.27c2241d9713@nixpkgs.nixlore.dev>
In-Reply-To: <220319@nixpkgs.nixlore.dev>
References: <220319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220319/commits/27c2241d9713edb614b60b584e3c6f2d911b84a1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index ae9d081231ac..8bea2eb38ef9 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -34,8 +34,8 @@ let
   # the build platform yet knows about the host `.pc` files.
   # Most configury allows setting $PKG_CONFIG to point to an
   # arbitrarily-named script which serves this purpose; however QT
-  # insists that it is named `pkg-config` with no target prefix.  So
-  # we re-wrap the host platform's pkg-config.
+  # insists that it is named `pkg-config` with no target prefix.
+  # So we re-wrap the host platform's pkg-config.
   pkg-config-wrapped-without-prefix = stdenv.mkDerivation {
     name = "pkg-config-wrapper-without-target-prefix";
     dontUnpack = true;
