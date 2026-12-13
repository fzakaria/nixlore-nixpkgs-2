From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyclone: 0.9.3 -> 0.9.4
Date: Sun, 13 Dec 2026 21:09:59 +0000
Message-ID: <602041.patch.a303b1299fbc@nixpkgs.nixlore.dev>
In-Reply-To: <602041@nixpkgs.nixlore.dev>
References: <602041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602041/commits/a303b1299fbcbf91a07720547a7a5f33463acd0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyclone/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyclone/package.nix b/pkgs/by-name/cy/cyclone/package.nix
index e98d4a4a5961..05031e506d3d 100644
--- a/pkgs/by-name/cy/cyclone/package.nix
+++ b/pkgs/by-name/cy/cyclone/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cyclone";
-  version = "0.9.3";
+  version = "0.9.4";
 
   src = fetchFromGitHub {
     owner = "porres";
     repo = "pd-cyclone";
     tag = "cyclone_${finalAttrs.version}";
-    hash = "sha256-nAnokWcy3Rd1nFctAb6F3DBwryQvB39zkFRos8sB0Ao=";
+    hash = "sha256-4XD7dFrY/l7En2RwQs60Glqy3j56ormJWTgCI0t8N+w=";
   };
 
   buildInputs = [ puredata ];
