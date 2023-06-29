From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] deepin.deepin-camera: 1.4.11 -> 1.4.13
Date: Thu, 29 Jun 2023 05:19:27 +0000
Message-ID: <240467.patch.b3f867c8ef86@nixpkgs.nixlore.dev>
In-Reply-To: <240467@nixpkgs.nixlore.dev>
References: <240467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240467/commits/b3f867c8ef867f4551f7a8c80d1bdd8541e9c0de
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/linuxdeepin/deepin-camera/compare/1.4.11...1.4.13
---
 pkgs/desktops/deepin/apps/deepin-camera/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/deepin/apps/deepin-camera/default.nix b/pkgs/desktops/deepin/apps/deepin-camera/default.nix
index a80381f041d1..e55640cbd094 100644
--- a/pkgs/desktops/deepin/apps/deepin-camera/default.nix
+++ b/pkgs/desktops/deepin/apps/deepin-camera/default.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation rec {
   pname = "deepin-camera";
-  version = "1.4.11";
+  version = "1.4.13";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "sha256-GQQFwlJNfdsi0GvDRMIorUnlbXrgbYl9H9aBedOm+ZQ=";
+    sha256 = "sha256-h4oCxtj9GwaZqioZ4vFx2Cq8a1w7lYQvOhDAd7x9gMU=";
   };
 
   # QLibrary and dlopen work with LD_LIBRARY_PATH
