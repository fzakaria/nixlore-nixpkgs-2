From: "Kirill A. Korinsky" <kirill@korins.ky>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/java/jprofiler/default.nix
Date: Sun, 03 Jul 2022 01:03:23 +0000
Message-ID: <179963.patch.26fc203d4056@nixpkgs.nixlore.dev>
In-Reply-To: <179963@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963/commits/26fc203d4056b6bc049e9632b8c0a420057e07c6
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/java/jprofiler/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
index d171817e3181..1237a6c29b57 100644
--- a/pkgs/development/tools/java/jprofiler/default.nix
+++ b/pkgs/development/tools/java/jprofiler/default.nix
@@ -116,7 +116,7 @@ in stdenv.mkDerivation (finalAttrs: rec {
         mkdir -p $out/Applications
         ln -s $out/bin/${pname}.app $out/Applications/${nameApp}.app
         ln -s ${jdk.home} $out/.install4j/jre
-      '';
+      '' + ''
 
     runHook postInstall
   '';
