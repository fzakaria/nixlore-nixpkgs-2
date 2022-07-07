From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] klee: order by alphabet
Date: Thu, 07 Jul 2022 09:06:57 +0000
Message-ID: <180466.patch.48bc488f8a7c@nixpkgs.nixlore.dev>
In-Reply-To: <180466@nixpkgs.nixlore.dev>
References: <180466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180466/commits/48bc488f8a7c2c0a45f6dd12ba0d73773b3b0d15
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/klee/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
index 8569f2ddd90e..ae4b7ee36636 100644
--- a/pkgs/applications/science/logic/klee/default.nix
+++ b/pkgs/applications/science/logic/klee/default.nix
@@ -68,8 +68,8 @@ clang.stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
-    cmake
     clang
+    cmake
   ];
 
   checkInputs = [
