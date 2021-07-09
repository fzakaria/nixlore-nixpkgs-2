From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/analysis/frama-c/default.nix
Date: Fri, 09 Jul 2021 16:20:45 +0000
Message-ID: <129768.patch.50115be13255@nixpkgs.nixlore.dev>
In-Reply-To: <129768@nixpkgs.nixlore.dev>
References: <129768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129768/commits/50115be1325582ca2fbb8ab50212ada8a2c72ae5
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/frama-c/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/frama-c/default.nix b/pkgs/development/tools/analysis/frama-c/default.nix
index 5d68fd31217c..9d87cb30520a 100644
--- a/pkgs/development/tools/analysis/frama-c/default.nix
+++ b/pkgs/development/tools/analysis/frama-c/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
   slang   = "Vanadium";
 
   src = fetchurl {
-    url    = "http://frama-c.com/download/frama-c-${version}-${slang}.tar.gz";
+    url    = "https://frama-c.com/download/frama-c-${version}-${slang}.tar.gz";
     sha256 = "0pdm3y2nfyjhpnicv1pg9j48llq86dmb591d2imnafp4xfqani0s";
   };
 
