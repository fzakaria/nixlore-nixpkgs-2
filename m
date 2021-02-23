From: "s1341" <s1341@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] grap: fix trailing whitespace
Date: Tue, 23 Feb 2021 14:46:17 +0000
Message-ID: <114129.patch.55b4cbd58837@nixpkgs.nixlore.dev>
In-Reply-To: <114129@nixpkgs.nixlore.dev>
References: <114129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114129/commits/55b4cbd588377237d2d9233f07b9f7da8c3d5d69
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/grap/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/security/grap/default.nix b/pkgs/tools/security/grap/default.nix
index 102337074adb..55cf123844ee 100644
--- a/pkgs/tools/security/grap/default.nix
+++ b/pkgs/tools/security/grap/default.nix
@@ -11,15 +11,15 @@ stdenv.mkDerivation rec {
     sha256 = "1fkdi7adfffxg1k4h6r9i69i3wi93s44c1j4cvr69blxsfh0mcnc";
   };
 
-  nativeBuildInputs = with pkgs; [ 
-    boost.all 
-    libseccomp 
-    flex 
+  nativeBuildInputs = with pkgs; [
+    boost.all
+    libseccomp
+    flex
     python3Packages.pefile
-    python3Packages.pyelftools 
+    python3Packages.pyelftools
     python3Packages.capstone
     swig4
-    bison 
+    bison
     cmake
   ];
 
