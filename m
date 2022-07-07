From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] klee: order by alphabet
Date: Thu, 07 Jul 2022 09:06:56 +0000
Message-ID: <180466.patch.0a401f068312@nixpkgs.nixlore.dev>
In-Reply-To: <180466@nixpkgs.nixlore.dev>
References: <180466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180466/commits/0a401f06831213e84cc9c79916820265293c6138
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/klee/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
index 2e436cde8f1f..8569f2ddd90e 100644
--- a/pkgs/applications/science/logic/klee/default.nix
+++ b/pkgs/applications/science/logic/klee/default.nix
@@ -58,13 +58,13 @@ clang.stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    llvmPackages_11.llvm
-    z3
-    stp
     cryptominisat
     gperftools
-    sqlite
     lit # Configure phase checking for lit
+    llvmPackages_11.llvm
+    sqlite
+    stp
+    z3
   ];
 
   nativeBuildInputs = [
