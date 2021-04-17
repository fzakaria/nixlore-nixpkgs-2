From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/nix/rnix-hashes/default.nix
Date: Sat, 17 Apr 2021 21:12:33 +0000
Message-ID: <119749.patch.2174552e6022@nixpkgs.nixlore.dev>
In-Reply-To: <119749@nixpkgs.nixlore.dev>
References: <119749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119749/commits/2174552e602265895b233d8ada190206f689b3f7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/rnix-hashes/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/nix/rnix-hashes/default.nix b/pkgs/tools/nix/rnix-hashes/default.nix
index fc8c53517c3c..acdf230749c8 100644
--- a/pkgs/tools/nix/rnix-hashes/default.nix
+++ b/pkgs/tools/nix/rnix-hashes/default.nix
@@ -12,6 +12,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   patches = [
+    # fix test failure
     (fetchpatch {
       url = "https://github.com/numtide/rnix-hashes/commit/62ab96cfd1efeade7d98efd9829eae8677bac9cc.patch";
       sha256 = "sha256-oE2fBt20FmO2cEUGivu2mKo3z6rbhVLXSF8SRvhibFs=";
