From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] grap: Drop name from description
Date: Tue, 23 Feb 2021 14:46:18 +0000
Message-ID: <114129.patch.ed27536a1d94@nixpkgs.nixlore.dev>
In-Reply-To: <114129@nixpkgs.nixlore.dev>
References: <114129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114129/commits/ed27536a1d9463a9bf307cb8f94565cb6e3bee6d
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/security/grap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/grap/default.nix b/pkgs/tools/security/grap/default.nix
index 55cf123844ee..c1b549d327f3 100644
--- a/pkgs/tools/security/grap/default.nix
+++ b/pkgs/tools/security/grap/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     substituteInPlace src/tools/grap/CMakeLists.txt --replace "/usr/local/bin" "$out/bin"
   '';
   meta = with lib; {
-    description = "grap: define and match graph patterns within binaries";
+    description = "Define and match graph patterns within binaries";
     longDescription = ''
       grap takes patterns and binary files, uses a Casptone-based disassembler to obtain the control flow graphs from the binaries, then matches the patterns against them.
 
