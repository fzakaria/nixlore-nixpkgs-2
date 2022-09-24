From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] libcamera: unstable-2022-09-03 -> unstable-2022-09-15
Date: Sat, 24 Sep 2022 09:45:21 +0000
Message-ID: <192742.patch.82b6e4dedc45@nixpkgs.nixlore.dev>
In-Reply-To: <192742@nixpkgs.nixlore.dev>
References: <192742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192742/commits/82b6e4dedc4571a323400ed10fc40a7c8bbfc93b
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fa44ead70018770852bf7978c15dfc366619debc)
Signed-off-by: Domen Kožar <domen@dev.si>
(cherry picked from commit 29a89385c30c13d8cebaad1404ee1035c28e62d9)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 pkgs/development/libraries/libcamera/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libcamera/default.nix b/pkgs/development/libraries/libcamera/default.nix
index 7e6185308412..ab2095be8fcd 100644
--- a/pkgs/development/libraries/libcamera/default.nix
+++ b/pkgs/development/libraries/libcamera/default.nix
@@ -21,12 +21,12 @@
 
 stdenv.mkDerivation {
   pname = "libcamera";
-  version = "unstable-2022-09-03";
+  version = "unstable-2022-09-15";
 
   src = fetchgit {
     url = "https://git.libcamera.org/libcamera/libcamera.git";
-    rev = "f1776100f55e70320a8938586bc8bf2f242addd4";
-    hash = "sha256-96AMemH+mSyPE26eiucwqUGYbK5uWNDNDgwAyeIAg6g=";
+    rev = "74ab3f778c848b20cbf8fe299170756ff6ebab1a";
+    hash = "sha256-w0I4L6xXTBUdqj30LpVW/KZW6bdoUeoW9lnMOW0OLJY=";
   };
 
   postPatch = ''
