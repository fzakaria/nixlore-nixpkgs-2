From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] antlr4: default to antlr4_12
Date: Mon, 13 Mar 2023 02:11:26 +0000
Message-ID: <220932.patch.2cec455632aa@nixpkgs.nixlore.dev>
In-Reply-To: <220932@nixpkgs.nixlore.dev>
References: <220932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220932/commits/2cec455632aab8a72dede16ea7e69fdb978bb3da
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b0c15270890d..11e52bdf8e09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17263,7 +17263,7 @@ with pkgs;
     antlr4_11
     antlr4_12;
 
-  antlr4 = antlr4_11;
+  antlr4 = antlr4_12;
 
   antlr = antlr4;
 
