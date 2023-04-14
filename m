From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] qc: use unix as platforms
Date: Fri, 14 Apr 2023 13:52:34 +0000
Message-ID: <226157.patch.bae70c172d95@nixpkgs.nixlore.dev>
In-Reply-To: <226157@nixpkgs.nixlore.dev>
References: <226157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226157/commits/bae70c172d95611f27182353cb98ff38332ac17a
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: rewine <luhongxu@deepin.org>
---
 pkgs/development/tools/qc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/qc/default.nix b/pkgs/development/tools/qc/default.nix
index 1b13ff03c1fc..bd1284d60466 100644
--- a/pkgs/development/tools/qc/default.nix
+++ b/pkgs/development/tools/qc/default.nix
@@ -35,6 +35,6 @@ buildGoModule rec {
     homepage = "https://github.com/qownnotes/qc";
     license = licenses.mit;
     maintainers = with maintainers; [ pbek totoroot ];
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = platforms.unix;
   };
 }
