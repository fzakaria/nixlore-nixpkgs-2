From: "Finn Krein" <finn@krein.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cytoscape: Dependency openjdk11 -> openjdk17
Date: Fri, 14 Jul 2023 20:57:06 +0000
Message-ID: <243542.patch.8a6d5acb5f02@nixpkgs.nixlore.dev>
In-Reply-To: <243542@nixpkgs.nixlore.dev>
References: <243542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243542/commits/8a6d5acb5f021ac5ee314a4f5954fb9f48ed3855
X-GitHub-Login: sents
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94608ea1f872..c4d3bfacf956 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39250,7 +39250,7 @@ with pkgs;
   convertall = qt5.callPackage ../applications/science/misc/convertall { };
 
   cytoscape = callPackage ../applications/science/misc/cytoscape {
-    jre = openjdk11;
+    jre = openjdk17;
   };
 
   faiss = callPackage ../development/libraries/science/math/faiss {
