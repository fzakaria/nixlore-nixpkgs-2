From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mafft: 7.487 -> 7.490
Date: Fri, 17 Sep 2021 09:47:01 +0000
Message-ID: <138255.patch.0524e8856b9e@nixpkgs.nixlore.dev>
In-Reply-To: <138255@nixpkgs.nixlore.dev>
References: <138255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138255/commits/0524e8856b9e72aa436b24e19e14e670a02a97f3
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/mafft/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/biology/mafft/default.nix b/pkgs/applications/science/biology/mafft/default.nix
index 3247400bcab7..764a0f0da83a 100644
--- a/pkgs/applications/science/biology/mafft/default.nix
+++ b/pkgs/applications/science/biology/mafft/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mafft";
-  version = "7.487";
+  version = "7.490";
 
   src = fetchurl {
     url = "https://mafft.cbrc.jp/alignment/software/mafft-${version}-with-extensions-src.tgz";
-    sha256 = "1wcfbpfivi6xx87xdswp0gfksandija8j8hbw1f9506ra5gga1ga";
+    sha256 = "0hb5jzcqdnjn3micm5z301lrnyvmn9pnnnxjz4h2wa4yicyz7vnn";
   };
 
   preBuild = ''
