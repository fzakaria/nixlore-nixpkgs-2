From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/omnisharp-roslyn/default.nix
Date: Tue, 22 Sep 2020 02:02:20 +0000
Message-ID: <98435.patch.fc3f2b8771ee@nixpkgs.nixlore.dev>
In-Reply-To: <98435@nixpkgs.nixlore.dev>
References: <98435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98435/commits/fc3f2b8771ee362af78ad53015ddad99dbee8c7e
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/omnisharp-roslyn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
index 089a5b0c32fd..11b6db6467d1 100644
--- a/pkgs/development/tools/omnisharp-roslyn/default.nix
+++ b/pkgs/development/tools/omnisharp-roslyn/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     cd ..
     cp -r src $out/
-    rm -rf $out/src/.msbuild
+    rm -r $out/src/.msbuild
     cp -r ${msbuild}/lib/mono/msbuild $out/src/.msbuild
 
     chmod -R u+w $out/src
