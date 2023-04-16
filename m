From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/28] lxqt.lxqt-admin: 1.2.0 -> 1.3.0
Date: Sun, 16 Apr 2023 17:24:01 +0000
Message-ID: <226508.patch.6182cbb4b3be@nixpkgs.nixlore.dev>
In-Reply-To: <226508@nixpkgs.nixlore.dev>
References: <226508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226508/commits/6182cbb4b3be85e8d8a74aacf6b415ffd7aa38f9
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt/lxqt-admin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lxqt/lxqt-admin/default.nix b/pkgs/desktops/lxqt/lxqt-admin/default.nix
index 75aa6a6a2571..540c04b85c59 100644
--- a/pkgs/desktops/lxqt/lxqt-admin/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-admin/default.nix
@@ -15,13 +15,13 @@
 
 mkDerivation rec {
   pname = "lxqt-admin";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = pname;
     rev = version;
-    sha256 = "0b6I45O4hUSnhP+IJJV8jesJgWpg3Y53TEaROhGQctY=";
+    sha256 = "glSxrSCr56lpdWca9q8hgnMcW22DNdsIyBzxPmQXQOY=";
   };
 
   nativeBuildInputs = [
