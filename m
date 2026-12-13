From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinyalsa: 2.0.0-unstable-2026-10-23 -> 2.0.0-unstable-2026-12-09
Date: Sun, 13 Dec 2026 21:22:49 +0000
Message-ID: <602047.patch.f620af0e1153@nixpkgs.nixlore.dev>
In-Reply-To: <602047@nixpkgs.nixlore.dev>
References: <602047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602047/commits/f620af0e1153b57487706fa7359d0475458a46f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinyalsa/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tinyalsa/package.nix b/pkgs/by-name/ti/tinyalsa/package.nix
index e904df92458d..d8cf47666c20 100644
--- a/pkgs/by-name/ti/tinyalsa/package.nix
+++ b/pkgs/by-name/ti/tinyalsa/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinyalsa";
-  version = "2.0.0-unstable-2026-10-23";
+  version = "2.0.0-unstable-2026-12-09";
 
   src = fetchFromGitHub {
     owner = "tinyalsa";
     repo = "tinyalsa";
-    rev = "a7cd26a17fe2add2ff38d2f281ed0b919187a068";
-    hash = "sha256-B2u9xjH3oHb5zrQyyKVUK86hx1Voq+AxdVP4n9ZYerg=";
+    rev = "0310596b6a50ac413fb8bfaa66385c4f01e8debb";
+    hash = "sha256-KZ8DbSEWZsEldGK/nl46/f1AdRanIWwp9pmhPdtV++E=";
   };
 
   separateDebugInfo = true;
