From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive: remove empty list
Date: Tue, 13 Jul 2021 20:05:47 +0000
Message-ID: <130126.patch.264cfed1b4b4@nixpkgs.nixlore.dev>
In-Reply-To: <130126@nixpkgs.nixlore.dev>
References: <130126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130126/commits/264cfed1b4b4bc2312b7f4e8b6d319de66d53142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/combine.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index 2e9ccc70ff2b..c503a1fd82a2 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -51,7 +51,7 @@ in (buildEnv {
   ];
 
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ ] ++ pkgList.extraInputs;
+  buildInputs = pkgList.extraInputs;
 
   # This is set primarily to help find-tarballs.nix to do its job
   passthru.packages = pkgList.all;
