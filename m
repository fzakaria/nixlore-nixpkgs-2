From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update pkgs/applications/science/logic/isabelle/default.nix
Date: Sun, 07 Mar 2021 15:48:42 +0000
Message-ID: <115339.patch.2e9d9fd5dc77@nixpkgs.nixlore.dev>
In-Reply-To: <115339@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339/commits/2e9d9fd5dc7748debb144698e19c9f55f220505e
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/isabelle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
index fcbe62d500ad..c7dc20945f13 100644
--- a/pkgs/applications/science/logic/isabelle/default.nix
+++ b/pkgs/applications/science/logic/isabelle/default.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
 
     echo 'PATH="${perl}/bin:$PATH"' >> etc/settings
 
-    rm -rf lib/classes heaps
+    rm -r lib/classes heaps
     '');
 
   buildPhase = ''
