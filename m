From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dgoss: add darwin support
Date: Wed, 20 Sep 2023 10:12:57 +0000
Message-ID: <256287.patch.1e529000bc07@nixpkgs.nixlore.dev>
In-Reply-To: <256287@nixpkgs.nixlore.dev>
References: <256287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256287/commits/1e529000bc073cbf63f8421c949c1290f153ce0a
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/dgoss/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/dgoss/default.nix b/pkgs/tools/misc/dgoss/default.nix
index a3651c3ef751..ef94e7241953 100644
--- a/pkgs/tools/misc/dgoss/default.nix
+++ b/pkgs/tools/misc/dgoss/default.nix
@@ -44,6 +44,6 @@ resholve.mkDerivation rec {
     license = licenses.asl20;
     mainProgram = "dgoss";
     maintainers = with maintainers; [ hyzual anthonyroussel ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
