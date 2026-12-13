From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluesky-pds: 0.4.600 -> 0.4.5069
Date: Sun, 13 Dec 2026 11:00:29 +0000
Message-ID: <601800.patch.2bbd7bf61b64@nixpkgs.nixlore.dev>
In-Reply-To: <601800@nixpkgs.nixlore.dev>
References: <601800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601800/commits/2bbd7bf61b64de98550287b5d741b9a75538a3dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluesky-pds/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/bluesky-pds/package.nix b/pkgs/by-name/bl/bluesky-pds/package.nix
index 52bc0183cefc..bded748bc205 100644
--- a/pkgs/by-name/bl/bluesky-pds/package.nix
+++ b/pkgs/by-name/bl/bluesky-pds/package.nix
@@ -27,13 +27,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pds";
-  version = "0.4.600";
+  version = "0.4.5069";
 
   src = fetchFromGitHub {
     owner = "bluesky-social";
     repo = "pds";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-scSKGKUJ3KyQTtQDZoeouwXb+2k3ez0ixv6V0lTnIE8=";
+    hash = "sha256-pAs9/wZMk/VxRUsSGpA6sgaHXW3UiW3/l06NdegejTs=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/service";
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-rIy6sydaXbewdQcscn11EvsXQOemPJIKIVLLEIwiYc4=";
+    hash = "sha256-uN38EsmbVnGLqTM18UFXqlaYyrZTq5PPCljSSse1W7E=";
   };
 
   buildPhase = ''
