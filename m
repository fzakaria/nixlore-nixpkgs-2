From: "whyvert" <91154413+whyvert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] source-code-pro: 2.038 -> 2.042
Date: Sat, 20 May 2023 18:43:42 +0000
Message-ID: <233065.patch.ca02a0e768ae@nixpkgs.nixlore.dev>
In-Reply-To: <233065@nixpkgs.nixlore.dev>
References: <233065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233065/commits/ca02a0e768ae88f0b6eb9f500263c751c090f371
X-GitHub-Login: sepia16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/source-code-pro/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/source-code-pro/default.nix b/pkgs/data/fonts/source-code-pro/default.nix
index c94e9aaca480..4d3f5155929b 100644
--- a/pkgs/data/fonts/source-code-pro/default.nix
+++ b/pkgs/data/fonts/source-code-pro/default.nix
@@ -2,18 +2,18 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "source-code-pro";
-  version = "2.038";
+  version = "2.042";
 
   src = fetchzip {
-    url = "https://github.com/adobe-fonts/source-code-pro/releases/download/${version}R-ro%2F1.058R-it%2F1.018R-VAR/OTF-source-code-pro-${version}R-ro-1.058R-it.zip";
+    url = "https://github.com/adobe-fonts/source-code-pro/releases/download/${version}R-u%2F1.062R-i%2F1.026R-vf/OTF-source-code-pro-${version}R-u_1.062R-i.zip";
     stripRoot = false;
-    hash = "sha256-ijeTLka131jf6B9xj/eNWK1T5r7r3aBXBgnVyRAxmuY=";
+    hash = "sha256-+BnfmD+AjObSoVxPvFAqbnMD2j5qf2YmbXGQtXoaiy0=";
   };
 
   installPhase = ''
     runHook preInstall
 
-    install -Dm644 *.otf -t $out/share/fonts/opentype
+    install -Dm644 OTF/*.otf -t $out/share/fonts/opentype
 
     runHook postInstall
   '';
