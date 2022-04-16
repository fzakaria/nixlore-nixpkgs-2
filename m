From: "papojari" <papojari-git.ovoid@aleeas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/games/kabeljau/default.nix
Date: Sat, 16 Apr 2022 14:55:34 +0000
Message-ID: <168930.patch.eec403aeea56@nixpkgs.nixlore.dev>
In-Reply-To: <168930@nixpkgs.nixlore.dev>
References: <168930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168930/commits/eec403aeea56155dd2c9c1e1b6022a2a90a54777
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/games/kabeljau/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/kabeljau/default.nix b/pkgs/games/kabeljau/default.nix
index cf6c7e56ba50..10314d17fb8b 100644
--- a/pkgs/games/kabeljau/default.nix
+++ b/pkgs/games/kabeljau/default.nix
@@ -22,7 +22,7 @@ stdenvNoCC.mkDerivation rec {
 
     mkdir -p $out/bin
     cp ${pname}.sh $out/bin/${pname}
-    wrapProgram $out/bin/${pname} --prefix PATH : ${
+    wrapProgram $out/bin/${pname} --suffix PATH : ${
       lib.makeBinPath [ bash dialog ]
     }
 
