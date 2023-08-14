From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cue-music: 0.9.18 -> 1.0
Date: Mon, 14 Aug 2023 11:04:32 +0000
Message-ID: <249095.patch.48a382803fdc@nixpkgs.nixlore.dev>
In-Reply-To: <249095@nixpkgs.nixlore.dev>
References: <249095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249095/commits/48a382803fdce1cb65ac8615faa91426fd9b5994
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cue/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/cue/default.nix b/pkgs/applications/audio/cue/default.nix
index 120e0863a7f5..dd740d1e1e58 100644
--- a/pkgs/applications/audio/cue/default.nix
+++ b/pkgs/applications/audio/cue/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cue";
-  version = "0.9.18";
+  version = "1.0";
 
   src = fetchFromGitHub {
     owner = "ravachol";
     repo = "cue";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-coW9tATbUX6Pi+fFFQ+7J0QuNyQo55ajSrGkKsqZGjg=";
+    hash = "sha256-4881jLC1AOxcmaZxhMrgnJ4dz/QCUbpWaKmac7TxDgo=";
   };
 
   strictDeps = true;
