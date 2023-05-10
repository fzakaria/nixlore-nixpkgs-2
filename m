From: "Sam Wight" <me@samw.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal_1_8: 1.8.1 -> 1.8.2
Date: Wed, 10 May 2023 15:54:26 +0000
Message-ID: <231101.patch.dd3651b95bf2@nixpkgs.nixlore.dev>
In-Reply-To: <231101@nixpkgs.nixlore.dev>
References: <231101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231101/commits/dd3651b95bf26cc6aba7f9a7ba7d6e2e64015d81
X-GitHub-Login: samwightt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index f418d7a7af93..52d1f30009a6 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -274,8 +274,8 @@ rec {
   };
 
   crystal_1_8 = generic {
-    version = "1.8.1";
-    sha256 = "sha256-t+1vM1m62UftCvfa90Dg6nqt6Zseh/GP/Gc1VfOa4+c=";
+    version = "1.8.2";
+    sha256 = "sha256-YAORdipzpC9CrFgZUFlFfjzlJQ6ZeA2ekVu8IfPOxR8=";
     binary = binaryCrystal_1_2;
   };
 
