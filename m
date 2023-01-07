From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] graalvm*-ce: add meta.sourceProvenance
Date: Sat, 07 Jan 2023 14:47:07 +0000
Message-ID: <209492.patch.3085ef40d993@nixpkgs.nixlore.dev>
In-Reply-To: <209492@nixpkgs.nixlore.dev>
References: <209492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209492/commits/3085ef40d99390a0f391b57ff7429a5492ffdbb9
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/graalvm/community-edition/mkGraal.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix b/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix
index a06cb310e108..5229552e43bf 100644
--- a/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix
@@ -319,6 +319,7 @@ let
       homepage = "https://www.graalvm.org/";
       description = "High-Performance Polyglot VM";
       license = with licenses; [ upl gpl2Classpath bsd3 ];
+      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
       maintainers = with maintainers; [
         bandresen
         hlolli
