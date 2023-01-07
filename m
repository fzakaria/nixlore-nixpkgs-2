From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] graalvm*-ce: add meta.mainProgram
Date: Sat, 07 Jan 2023 14:47:08 +0000
Message-ID: <209492.patch.755864aba049@nixpkgs.nixlore.dev>
In-Reply-To: <209492@nixpkgs.nixlore.dev>
References: <209492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209492/commits/755864aba04941be5b0c6ae47b4c09615502d2d7
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/graalvm/community-edition/mkGraal.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix b/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix
index 5229552e43bf..bd2d4413ec52 100644
--- a/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix
@@ -320,6 +320,7 @@ let
       description = "High-Performance Polyglot VM";
       license = with licenses; [ upl gpl2Classpath bsd3 ];
       sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+      mainProgram = "java";
       maintainers = with maintainers; [
         bandresen
         hlolli
