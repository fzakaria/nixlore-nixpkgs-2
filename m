From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/nix/nix-script/default.nix
Date: Tue, 20 Jul 2021 09:51:13 +0000
Message-ID: <130742.patch.434306c1610b@nixpkgs.nixlore.dev>
In-Reply-To: <130742@nixpkgs.nixlore.dev>
References: <130742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130742/commits/434306c1610b8775bcd49c66afa53c123da21148
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nix-script/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/nix/nix-script/default.nix b/pkgs/tools/nix/nix-script/default.nix
index e9df80d7906e..f9077ef13871 100644
--- a/pkgs/tools/nix/nix-script/default.nix
+++ b/pkgs/tools/nix/nix-script/default.nix
@@ -15,7 +15,6 @@ stdenv.mkDerivation {
     (haskellPackages.ghcWithPackages (hs: with hs; [ posix-escape ]))
   ];
 
-  #phases = [ "buildPhase" "installPhase" "fixupPhase" ];
   buildPhase = ''
     runHook preBuild
 
