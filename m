From: "papojari" <papojari-git.ovoid@aleeas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/games/kabeljau/default.nix
Date: Sat, 16 Apr 2022 14:55:35 +0000
Message-ID: <168930.patch.6fc05a99c87b@nixpkgs.nixlore.dev>
In-Reply-To: <168930@nixpkgs.nixlore.dev>
References: <168930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168930/commits/6fc05a99c87b1b58031e94f35455fcb3e33377b6
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/kabeljau/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/kabeljau/default.nix b/pkgs/games/kabeljau/default.nix
index 10314d17fb8b..e4f77df3dfe8 100644
--- a/pkgs/games/kabeljau/default.nix
+++ b/pkgs/games/kabeljau/default.nix
@@ -23,7 +23,7 @@ stdenvNoCC.mkDerivation rec {
     mkdir -p $out/bin
     cp ${pname}.sh $out/bin/${pname}
     wrapProgram $out/bin/${pname} --suffix PATH : ${
-      lib.makeBinPath [ bash dialog ]
+      lib.makeBinPath [ dialog ]
     }
 
     runHook postInstall
