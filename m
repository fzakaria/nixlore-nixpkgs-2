From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] qc: add totoroot as maintainer
Date: Fri, 14 Apr 2023 13:52:31 +0000
Message-ID: <226157.patch.71da54e9f37d@nixpkgs.nixlore.dev>
In-Reply-To: <226157@nixpkgs.nixlore.dev>
References: <226157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226157/commits/71da54e9f37dde9b8323c21bdf789e5066e74c0d
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/qc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/qc/default.nix b/pkgs/development/tools/qc/default.nix
index ff2f23453700..4f5ca4c14820 100644
--- a/pkgs/development/tools/qc/default.nix
+++ b/pkgs/development/tools/qc/default.nix
@@ -34,7 +34,7 @@ buildGoModule rec {
     description = "QOwnNotes command-line snippet manager";
     homepage = "https://github.com/qownnotes/qc";
     license = licenses.mit;
-    maintainers = with maintainers; [ pbek ];
+    maintainers = with maintainers; [ pbek totoroot ];
     platforms = platforms.linux ++ platforms.darwin;
   };
 }
