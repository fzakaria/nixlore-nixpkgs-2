From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] goss: add anthonyroussel to maintainers
Date: Mon, 04 Sep 2023 10:33:45 +0000
Message-ID: <253245.patch.27b998f564f6@nixpkgs.nixlore.dev>
In-Reply-To: <253245@nixpkgs.nixlore.dev>
References: <253245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253245/commits/27b998f564f6effc43b2950bcc3d51a0391d5b2c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/goss/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/goss/default.nix b/pkgs/tools/misc/goss/default.nix
index cfb8833d8a473..09c0e4d369371 100644
--- a/pkgs/tools/misc/goss/default.nix
+++ b/pkgs/tools/misc/goss/default.nix
@@ -37,6 +37,6 @@ buildGoModule rec {
     '';
     license = licenses.asl20;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ hyzual jk ];
+    maintainers = with maintainers; [ hyzual jk anthonyroussel ];
   };
 }
