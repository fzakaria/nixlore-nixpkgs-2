From: "Subhrajyoti Sen" <subhrajyoti12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kotlin: add maintainer SubhrajyotiSen
Date: Thu, 17 Jun 2021 10:07:14 +0000
Message-ID: <127198.patch.81b9791a9998@nixpkgs.nixlore.dev>
In-Reply-To: <127198@nixpkgs.nixlore.dev>
References: <127198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127198/commits/81b9791a9998408f3d6e6a866cc6ae4f74251e1d
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/kotlin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/kotlin/default.nix b/pkgs/development/compilers/kotlin/default.nix
index 0fb58bfeda4f..08a1ce075984 100644
--- a/pkgs/development/compilers/kotlin/default.nix
+++ b/pkgs/development/compilers/kotlin/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     homepage = "https://kotlinlang.org/";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers;
-      [ ];
+      [ SubhrajyotiSen ];
     platforms = lib.platforms.all;
   };
 }
