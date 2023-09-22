From: "Malte Poll" <mp@edgeless.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dnf5: remove unused dependencies glib and libpeas
Date: Fri, 22 Sep 2023 14:20:54 +0000
Message-ID: <256701.patch.d777abffd8c9@nixpkgs.nixlore.dev>
In-Reply-To: <256701@nixpkgs.nixlore.dev>
References: <256701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256701/commits/d777abffd8c9cf2ca4fd46b698b824a4b160bb42
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/dnf5/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/tools/package-management/dnf5/default.nix b/pkgs/tools/package-management/dnf5/default.nix
index 1234ddd76d30..ba7e1bb76637 100644
--- a/pkgs/tools/package-management/dnf5/default.nix
+++ b/pkgs/tools/package-management/dnf5/default.nix
@@ -8,10 +8,8 @@
 , pkg-config
 , cppunit
 , fmt
-, glib
 , json_c
 , libmodulemd
-, libpeas
 , librepo
 , libsmartcols
 , libsolv
@@ -39,10 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     cppunit
     fmt
-    glib
     json_c
     libmodulemd
-    libpeas
     librepo
     libsmartcols
     libsolv
