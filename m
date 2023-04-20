From: "Evangelos Paterakis" <evan@geopjr.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal_1_8: 1.8.0 -> 1.8.1
Date: Thu, 20 Apr 2023 19:21:27 +0000
Message-ID: <227320.patch.5ef2a2bfc9c2@nixpkgs.nixlore.dev>
In-Reply-To: <227320@nixpkgs.nixlore.dev>
References: <227320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227320/commits/5ef2a2bfc9c2b9e36e4f4cbea6aea432a2058f7c
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index d35869b4a78a..f418d7a7af93 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -274,8 +274,8 @@ rec {
   };
 
   crystal_1_8 = generic {
-    version = "1.8.0";
-    sha256 = "sha256-oTvBKrfDkrpJg4gaOVrrKWfsqZC+Z9Lp/jt4ye+Iw/M=";
+    version = "1.8.1";
+    sha256 = "sha256-t+1vM1m62UftCvfa90Dg6nqt6Zseh/GP/Gc1VfOa4+c=";
     binary = binaryCrystal_1_2;
   };
 
