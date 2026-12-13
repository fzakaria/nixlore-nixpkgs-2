From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headsetcontrol: 4.3.0 -> 4.4.0
Date: Sun, 13 Dec 2026 22:48:25 +0000
Message-ID: <602103.patch.b6b1522fd757@nixpkgs.nixlore.dev>
In-Reply-To: <602103@nixpkgs.nixlore.dev>
References: <602103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602103/commits/b6b1522fd7579c59aa16838cafc85a6549da65a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/headsetcontrol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/headsetcontrol/package.nix b/pkgs/by-name/he/headsetcontrol/package.nix
index 1067c0f1042b..5c3fe55b7c96 100644
--- a/pkgs/by-name/he/headsetcontrol/package.nix
+++ b/pkgs/by-name/he/headsetcontrol/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "headsetcontrol";
-  version = "4.3.0";
+  version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "Sapd";
     repo = "HeadsetControl";
     rev = finalAttrs.version;
-    sha256 = "sha256-+zr7ifvONp3l/gEa/UeB2ovziLcoE89Tqu9TZ+ChcDs=";
+    sha256 = "sha256-meKXnQwr50N2VBBfl8DBM5+LMOQAw08xs34f1PkUsWo=";
   };
 
   nativeBuildInputs = [
