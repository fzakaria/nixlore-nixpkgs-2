From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m2install: deprecate phases
Date: Sun, 15 Aug 2021 11:13:43 +0000
Message-ID: <134166.patch.d5a540c52a07@nixpkgs.nixlore.dev>
In-Reply-To: <134166@nixpkgs.nixlore.dev>
References: <134166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134166/commits/d5a540c52a07aa2ead33385770132df46e7d95c7
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/java-modules/m2install.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/java-modules/m2install.nix b/pkgs/development/java-modules/m2install.nix
index 3a289c9c9c4a..1e3b260b4453 100644
--- a/pkgs/development/java-modules/m2install.nix
+++ b/pkgs/development/java-modules/m2install.nix
@@ -17,5 +17,5 @@ in stdenv.mkDerivation {
     cp $src $out/m2/$m2Path/$m2File
   '';
 
-  phases = "installPhase";
+  dontUnpack = true;
 }
