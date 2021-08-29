From: "Joseph Crail" <jbcrail@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Set platform as Linux-only
Date: Sun, 29 Aug 2021 05:01:54 +0000
Message-ID: <136078.patch.e71c3606386e@nixpkgs.nixlore.dev>
In-Reply-To: <136078@nixpkgs.nixlore.dev>
References: <136078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136078/commits/e71c3606386e6bc93f943b7b17536340e29ce8b9
X-GitHub-Login: jbcrail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/dwz/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/dwz/default.nix b/pkgs/development/tools/misc/dwz/default.nix
index 807ebc2241f9..0a13d4a68dd0 100644
--- a/pkgs/development/tools/misc/dwz/default.nix
+++ b/pkgs/development/tools/misc/dwz/default.nix
@@ -18,6 +18,6 @@ stdenv.mkDerivation rec {
     description = "DWARF optimization and duplicate removal tool";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ jbcrail ];
-    platforms = platforms.all;
+    platforms = platforms.linux;
   };
 }
