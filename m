From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/iqueue/default.nix
Date: Thu, 23 Sep 2021 02:04:12 +0000
Message-ID: <139064.patch.1c7f6562e20a@nixpkgs.nixlore.dev>
In-Reply-To: <139064@nixpkgs.nixlore.dev>
References: <139064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139064/commits/1c7f6562e20af6f7c75e8e8e666784f6ed8c2394
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/iqueue/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/iqueue/default.nix b/pkgs/development/libraries/iqueue/default.nix
index e658a4eae34b..04fd7202d1d1 100644
--- a/pkgs/development/libraries/iqueue/default.nix
+++ b/pkgs/development/libraries/iqueue/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation rec {
   pname = "iqueue";
   version = "0.1.0";
   src = fetchurl {
-    url = "https://github.com/twosigma/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";
+    url = "https://github.com/twosigma/iqueue/releases/download/v${version}/iqueue-${version}.tar.gz";
     sha256 = "0049fnr02k15gr21adav33swrwxrpbananilnrp63vp5zs5v9m4x";
   };
 
