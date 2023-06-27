From: "Peter Sanford" <psanford@sanford.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra: add aarch64-linux platform
Date: Tue, 27 Jun 2023 17:15:31 +0000
Message-ID: <240164.patch.dcfe5eb6a9c3@nixpkgs.nixlore.dev>
In-Reply-To: <240164@nixpkgs.nixlore.dev>
References: <240164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240164/commits/dcfe5eb6a9c33328193ecdf9c8c6ad8e1977d637
X-GitHub-Login: psanford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/build.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index d3e41984453c..9f705b1c12a0 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -171,7 +171,7 @@ in stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A software reverse engineering (SRE) suite of tools developed by NSA's Research Directorate in support of the Cybersecurity mission";
     homepage = "https://ghidra-sre.org/";
-    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
+    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
     sourceProvenance = with sourceTypes; [
       fromSource
       binaryBytecode  # deps
