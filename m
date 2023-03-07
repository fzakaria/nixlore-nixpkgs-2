From: "Brandon Owen" <brandon.owen@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tiledb: 2.3.3 -> 2.14.1
Date: Tue, 07 Mar 2023 03:22:31 +0000
Message-ID: <219922.patch.5bcc6fe37c17@nixpkgs.nixlore.dev>
In-Reply-To: <219922@nixpkgs.nixlore.dev>
References: <219922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219922/commits/5bcc6fe37c17e3c7c6729b1d006f1dff931c2e8f
X-GitHub-Login: umeat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tiledb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/tiledb/default.nix b/pkgs/development/libraries/tiledb/default.nix
index bb71b7ca9093..a84b1a4ed7db 100644
--- a/pkgs/development/libraries/tiledb/default.nix
+++ b/pkgs/development/libraries/tiledb/default.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation rec {
   pname = "tiledb";
-  version = "2.3.3";
+  version = "2.14.1";
 
   src = fetchFromGitHub {
     owner = "TileDB-Inc";
     repo = "TileDB";
     rev = version;
-    sha256 = "sha256-3Z5+QUzo2f24q11j6s8KX2vHLFkipFvGk2VFComWW/o=";
+    sha256 = "1waa5ca0piw76szaf4a44xb58r4fasqfcfdfvznca915nxdszgvm";
   };
 
   # (bundled) blosc headers have a warning on some archs that it will be using
