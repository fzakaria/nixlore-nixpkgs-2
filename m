From: "TilCreator J" <tilcreator@tc-j.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pipecontrol: Move qttools to nativeBuildInputs
Date: Sat, 19 Mar 2022 02:19:35 +0000
Message-ID: <164808.patch.01d5f5c324c8@nixpkgs.nixlore.dev>
In-Reply-To: <164808@nixpkgs.nixlore.dev>
References: <164808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164808/commits/01d5f5c324c8804a4c1ab7e50a60e904ace7d548
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pipecontrol/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/pipecontrol/default.nix b/pkgs/applications/audio/pipecontrol/default.nix
index 65404da3cee7..4acba5d75ee0 100644
--- a/pkgs/applications/audio/pipecontrol/default.nix
+++ b/pkgs/applications/audio/pipecontrol/default.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
     cmake
     extra-cmake-modules
     wrapQtAppsHook
+    qttools
   ];
 
   buildInputs = [
@@ -37,7 +38,6 @@ stdenv.mkDerivation rec {
     kirigami2
     kcoreaddons
     ki18n
-    qttools
     qtquickcontrols2
   ];
 
