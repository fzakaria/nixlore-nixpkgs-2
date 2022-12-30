From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/compilers/souffle/default.nix
Date: Fri, 30 Dec 2022 15:37:56 +0000
Message-ID: <208373.patch.6003306bd124@nixpkgs.nixlore.dev>
In-Reply-To: <208373@nixpkgs.nixlore.dev>
References: <208373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208373/commits/6003306bd1242378810f602ea402c76da0a209fe
X-GitHub-Login: bcardiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/souffle/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/souffle/default.nix b/pkgs/development/compilers/souffle/default.nix
index 718697b5d94c..96d3b5f6fc42 100644
--- a/pkgs/development/compilers/souffle/default.nix
+++ b/pkgs/development/compilers/souffle/default.nix
@@ -19,7 +19,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-wdTBSmyA2I+gaSV577NNKA2oY2fdVTGmvV7h15NY1tU=";
   };
 
-  patches = [ ./threads.patch ] ++ [
+  patches = [
+    ./threads.patch
     (fetchpatch {
       name = "missing-override.patch";
       url = "https://github.com/souffle-lang/souffle/commit/da2d778f0cca94f206686546fa56b9ffc738ad75.patch";
