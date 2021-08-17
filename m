From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/lucene++/default.nix
Date: Tue, 17 Aug 2021 16:33:48 +0000
Message-ID: <134481.patch.9f28ca1a2f26@nixpkgs.nixlore.dev>
In-Reply-To: <134481@nixpkgs.nixlore.dev>
References: <134481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134481/commits/9f28ca1a2f264c29b20ee6605332ed7cd8dd8ae0
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/lucene++/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/lucene++/default.nix b/pkgs/development/libraries/lucene++/default.nix
index 10c357516390..ef55541ed777 100644
--- a/pkgs/development/libraries/lucene++/default.nix
+++ b/pkgs/development/libraries/lucene++/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
             --replace "add_subdirectory(gtest)" ""
   '';
 
-  checkPhase= ''
+  checkPhase = ''
     runHook preCheck
     LD_LIBRARY_PATH=$PWD/src/contrib:$PWD/src/core \
             src/test/lucene++-tester
