From: "Joseph Crail" <jbcrail@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update license
Date: Sun, 29 Aug 2021 05:01:51 +0000
Message-ID: <136078.patch.8a3f1d980fed@nixpkgs.nixlore.dev>
In-Reply-To: <136078@nixpkgs.nixlore.dev>
References: <136078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136078/commits/8a3f1d980fed31e7a90a26b55f3c4221e7f075a4
X-GitHub-Login: jbcrail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/dwz/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/dwz/default.nix b/pkgs/development/tools/misc/dwz/default.nix
index 29708ac23899..ad7ba2df77f0 100644
--- a/pkgs/development/tools/misc/dwz/default.nix
+++ b/pkgs/development/tools/misc/dwz/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://sourceware.org/dwz/";
     description = "DWARF optimization and duplicate removal tool";
-    license = licenses.gpl3;
+    license = licenses.gpl2Plus;
     maintainers = with maintainers; [ jbcrail ];
     platforms = platforms.all;
   };
