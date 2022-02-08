From: "Dmitry Bogatov" <github-v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/version-management/rcshist/default.nix
Date: Tue, 08 Feb 2022 01:38:50 +0000
Message-ID: <158533.patch.439d5e2a3680@nixpkgs.nixlore.dev>
In-Reply-To: <158533@nixpkgs.nixlore.dev>
References: <158533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158533/commits/439d5e2a368096e61ddf8a79ee751f2af4fda943
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../version-management/rcshist/default.nix    | 36 +++++++++----------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/version-management/rcshist/default.nix b/pkgs/applications/version-management/rcshist/default.nix
index 60e6152f7215..cd1769722779 100644
--- a/pkgs/applications/version-management/rcshist/default.nix
+++ b/pkgs/applications/version-management/rcshist/default.nix
@@ -2,21 +2,21 @@
 , stdenv
 , fetchurl
 }:
-stdenv.mkDerivation
-  {
-    pname = "rcshist";
-    version = "1.04";
-    src =
-      fetchurl
-        {
-          url = "https://invisible-island.net/datafiles/release/rcshist.tar.gz";
-          sha256 = "01ab3xwgm934lxr8bm758am3vxwx4hxx7cc9prbgqj5nh30vdg1n";
-        };
-    meta = {
-      description = "Utitity to display complete revision history of a set of RCS files";
-      homepage = "https://invisible-island.net/rcshist/rcshist.html";
-      license = lib.licenses.bsd2;
-      maintainers = [ lib.maintainers.kaction ];
-      platforms = lib.platforms.unix;
-    };
-  }
+
+stdenv.mkDerivation {
+  pname = "rcshist";
+  version = "1.04";
+
+  src = fetchurl {
+    url = "https://invisible-island.net/datafiles/release/rcshist.tar.gz";
+    sha256 = "01ab3xwgm934lxr8bm758am3vxwx4hxx7cc9prbgqj5nh30vdg1n";
+  };
+
+  meta = {
+    description = "Utitity to display complete revision history of a set of RCS files";
+    homepage = "https://invisible-island.net/rcshist/rcshist.html";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.kaction ];
+    platforms = lib.platforms.unix;
+  };
+}
