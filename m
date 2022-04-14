From: "Bas Alberts" <13686387+anticomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update pkgs/development/tools/analysis/codeql/default.nix
Date: Thu, 14 Apr 2022 01:29:58 +0000
Message-ID: <168571.patch.06f967724b79@nixpkgs.nixlore.dev>
In-Reply-To: <168571@nixpkgs.nixlore.dev>
References: <168571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168571/commits/06f967724b79276f69524186bc9970d843262e0b
X-GitHub-Login: anticomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Drew <drewrisinger@users.noreply.github.com>
---
 pkgs/development/tools/analysis/codeql/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
index f62091269f53..8b4ae3a2eed5 100644
--- a/pkgs/development/tools/analysis/codeql/default.nix
+++ b/pkgs/development/tools/analysis/codeql/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     ln -s ${jdk11} $out/codeql/tools/linux64/java
 
     ln -s $out/codeql/codeql $out/bin/
-    '';
+  '';
 
   meta = with lib; {
     description = "Semantic code analysis engine";
