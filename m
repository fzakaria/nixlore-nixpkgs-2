From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] antlr4: default to antlr4_13
Date: Mon, 19 Jun 2023 09:09:58 +0000
Message-ID: <238543.patch.5ca54e9579d4@nixpkgs.nixlore.dev>
In-Reply-To: <238543@nixpkgs.nixlore.dev>
References: <238543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238543/commits/5ca54e9579d4a47cac5036be47b69e1bbadf66e6
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c29417464c91..7e765d5de032 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18605,7 +18605,7 @@ with pkgs;
     antlr4_12
     antlr4_13;
 
-  antlr4 = antlr4_12;
+  antlr4 = antlr4_13;
 
   antlr = antlr4;
 
