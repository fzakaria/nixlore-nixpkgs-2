From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urn-timer: unstable-2023-07-01 -> unstable-2023-07-28
Date: Mon, 31 Jul 2023 02:01:52 +0000
Message-ID: <246283.patch.57668834cfe3@nixpkgs.nixlore.dev>
In-Reply-To: <246283@nixpkgs.nixlore.dev>
References: <246283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246283/commits/57668834cfe3f9ac0669633fbc05087346d5026a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/urn-timer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/urn-timer/default.nix b/pkgs/tools/misc/urn-timer/default.nix
index df0d3bdee244..b42a2849c1ee 100644
--- a/pkgs/tools/misc/urn-timer/default.nix
+++ b/pkgs/tools/misc/urn-timer/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "urn-timer";
-  version = "unstable-2023-07-01";
+  version = "unstable-2023-07-28";
 
   src = fetchFromGitHub {
     owner = "paoloose";
     repo = "urn";
-    rev = "8efdabcdd806b3b8997b82925d26209e6da8311b";
-    hash = "sha256-lQVdHD3IkITJ2P2zimhFLTxmOzZkdWOg/RhR2xlBLJU=";
+    rev = "70cc5bf6bc57593226a1648f9dd64353384dee87";
+    hash = "sha256-acWcGBqwBVOcdy8N++1xVMjfWjTN6Ev3bRGj4BDos0E=";
   };
 
   postPatch = ''
