From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meta
Date: Wed, 13 Jul 2022 13:07:11 +0000
Message-ID: <181361.patch.c8e1f7d97d01@nixpkgs.nixlore.dev>
In-Reply-To: <181361@nixpkgs.nixlore.dev>
References: <181361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181361/commits/c8e1f7d97d012871cdd18acfca54a131d4f1293e
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/keyd/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/keyd/default.nix b/pkgs/tools/inputmethods/keyd/default.nix
index dec6919a241c..a2ff8c4b10c2 100644
--- a/pkgs/tools/inputmethods/keyd/default.nix
+++ b/pkgs/tools/inputmethods/keyd/default.nix
@@ -36,8 +36,9 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "keyd";
-    # license = licenses.gpl3;
+    description = "A key remapping daemon for linux.";
+    license = licenses.mit;
     maintainers = with maintainers; [ peterhoeg ];
+    platforms = platforms.linux;
   };
 }
