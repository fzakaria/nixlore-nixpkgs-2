From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] quarto: fix formatting
Date: Sun, 14 Aug 2022 19:17:33 +0000
Message-ID: <186697.patch.e7a66a4a2200@nixpkgs.nixlore.dev>
In-Reply-To: <186697@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697/commits/e7a66a4a2200ee37703f90c104c716f8b1b18e70
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/quarto/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
index d78432f734f4..38eea0a70f56 100644
--- a/pkgs/development/libraries/quarto/default.nix
+++ b/pkgs/development/libraries/quarto/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   ];
 
   patches = [
-      ./fix-deno-path.patch
+    ./fix-deno-path.patch
   ];
 
   dontStrip = true;
