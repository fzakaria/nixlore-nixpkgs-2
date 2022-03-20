From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/27] chickenEggs.check-errors: init at 3.2.0
Date: Sun, 20 Mar 2022 22:30:58 +0000
Message-ID: <165023.patch.bdfbb00e0c53@nixpkgs.nixlore.dev>
In-Reply-To: <165023@nixpkgs.nixlore.dev>
References: <165023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165023/commits/bdfbb00e0c530588704ae3eb6d5fd83a1dcd7e06
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/5/eggs.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/compilers/chicken/5/eggs.nix b/pkgs/development/compilers/chicken/5/eggs.nix
index 9db7901792ce..5c6e8d6e4733 100644
--- a/pkgs/development/compilers/chicken/5/eggs.nix
+++ b/pkgs/development/compilers/chicken/5/eggs.nix
@@ -50,6 +50,20 @@ rec {
     ];
   };
 
+  check-errors = eggDerivation {
+    name = "check-errors-3.2.0";
+
+    src = fetchegg {
+      name = "check-errors";
+      version = "3.2.0";
+      sha256 = "0d0hpq1nmwyvbg162bqzgk62f70rin0pxsr5a3pgx6xin5i3ngah";
+    };
+
+    buildInputs = [
+      
+    ];
+  };
+
   matchable = eggDerivation {
     name = "matchable-1.1";
 
