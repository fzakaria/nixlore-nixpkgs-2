From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] swap maintainer
Date: Mon, 18 Jul 2022 04:40:19 +0000
Message-ID: <181900.patch.0dd53c79dcbf@nixpkgs.nixlore.dev>
In-Reply-To: <181900@nixpkgs.nixlore.dev>
References: <181900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181900/commits/0dd53c79dcbf94a990a5cd8defb7b515aa0033c5
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ix/default.nix b/pkgs/tools/misc/ix/default.nix
index 85a1ca085e14..e3fc85406e8e 100644
--- a/pkgs/tools/misc/ix/default.nix
+++ b/pkgs/tools/misc/ix/default.nix
@@ -30,7 +30,7 @@ resholve.mkDerivation {
   meta = with lib; {
     homepage = "http://ix.io";
     description = "Command line pastebin";
-    maintainers = with maintainers; [ asymmetric ];
+    maintainers = with maintainers; [ peterhoeg ];
     platforms = platforms.all;
   };
 }
