From: "Simarra" <loic.martel@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] cozy-drive: v3.30.0>v3.30.1
Date: Sat, 05 Mar 2022 10:19:31 +0000
Message-ID: <162870.patch.f250d7808294@nixpkgs.nixlore.dev>
In-Reply-To: <162870@nixpkgs.nixlore.dev>
References: <162870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162870/commits/f250d7808294535cf72bd0e775d4d4777e3e53ef
X-GitHub-Login: Simarra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cozy-drive/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cozy-drive/default.nix b/pkgs/applications/networking/cozy-drive/default.nix
index 92447e2c7d58..75a11b0ea12c 100644
--- a/pkgs/applications/networking/cozy-drive/default.nix
+++ b/pkgs/applications/networking/cozy-drive/default.nix
@@ -5,12 +5,12 @@
 
 let
   pname = "cozydrive";
-  version = "3.30.0";
+  version = "3.30.1";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://github.com/cozy-labs/cozy-desktop/releases/download/v${version}/Cozy-Drive-${version}-x86_64.AppImage";
-    sha256 = "1slgsjm616063kaz47437s2zaq9zl08239nwmrlgxf6873x1y33d";
+    sha256 = "06w305l5iadd4k70jvrvw2scwlfxycign2nz0f2vrwwhqy8bpfqs";
   };
   appimageContents = appimageTools.extract { inherit name src; };
 
