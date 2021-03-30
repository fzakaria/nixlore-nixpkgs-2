From: "Lars Rasmusson" <Lars.Rasmusson@ri.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] corrected to 1.2.4 checksum
Date: Tue, 30 Mar 2021 14:01:25 +0000
Message-ID: <118069.patch.3addc79aaf74@nixpkgs.nixlore.dev>
In-Reply-To: <118069@nixpkgs.nixlore.dev>
References: <118069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118069/commits/3addc79aaf74f06a25472c67b707224ee6b17f06
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/equations/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/equations/default.nix b/pkgs/development/coq-modules/equations/default.nix
index 338b84c81bb4..21ea9fd5e539 100644
--- a/pkgs/development/coq-modules/equations/default.nix
+++ b/pkgs/development/coq-modules/equations/default.nix
@@ -38,7 +38,7 @@ with lib; mkCoqDerivation {
     release."1.2.3+coq8.12".rev       = "v1.2.3-8.12";
     release."1.2.3+coq8.12".sha256    = "1y0jkvzyz5ssv5vby41p1i8zs7nsdc8g3pzyq73ih9jz8h252643";
     release."1.2.4+coq8.13".rev       = "v1.2.4-8.13";
-    release."1.2.4+coq8.13".sha256    = "0j3syp3fzb9n8xg3jadgryzcaaf6vi1n320fv7naadyzb2hn42al";
+    release."1.2.4+coq8.13".sha256    = "0i014lshsdflzw6h0qxra9d2f0q82vffxv2f29awbb9ad0p4rq4q";
 
   mlPlugin = true;
   preBuild = "coq_makefile -f _CoqProject -o Makefile";
