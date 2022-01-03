From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Removed Trailing Whitespaces
Date: Mon, 03 Jan 2022 12:05:44 +0000
Message-ID: <153317.patch.020e87b5d295@nixpkgs.nixlore.dev>
In-Reply-To: <153317@nixpkgs.nixlore.dev>
References: <153317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153317/commits/020e87b5d295737265fb5c7c68f8fd68e5ad7857
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/kafdrop/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/kafdrop/default.nix b/pkgs/development/tools/misc/kafdrop/default.nix
index 69a1aa878c48..ffec35f3ba75 100644
--- a/pkgs/development/tools/misc/kafdrop/default.nix
+++ b/pkgs/development/tools/misc/kafdrop/default.nix
@@ -27,7 +27,7 @@ let
     outputHashMode = "recursive";
     outputHash = "sha256-X67wCwxC1Z7H+vDUKPsjx8PGSm7O5JVA7/f9tvKobyA=";
   };
-  
+
 in
 stdenv.mkDerivation rec {
   pname = "kafdrop";
@@ -40,8 +40,8 @@ stdenv.mkDerivation rec {
   '';
   installPhase =''
     mkdir -p $out/bin
-    mkdir -p $out/share/java           
-    mv target/${pname}-${version}-SNAPSHOT.jar $out/share/java/           
+    mkdir -p $out/share/java
+    mv target/${pname}-${version}-SNAPSHOT.jar $out/share/java/
     makeWrapper ${jre}/bin/java $out/bin/${pname} \
         --add-flags "-jar $out/share/java/${pname}-${version}-SNAPSHOT.jar"
                 '';
