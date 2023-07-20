From: "dariof4" <dazedtank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cozette: 1.20.1 -> 1.21.0
Date: Thu, 20 Jul 2023 11:33:45 +0000
Message-ID: <244484.patch.afb157b3fead@nixpkgs.nixlore.dev>
In-Reply-To: <244484@nixpkgs.nixlore.dev>
References: <244484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244484/commits/afb157b3feadc843e6532ea080e1ed8a7087b59f
X-GitHub-Login: dariof4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog : https://github.com/slavfox/Cozette/blob/v.1.21.0/CHANGELOG.md
---
 pkgs/data/fonts/cozette/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/cozette/default.nix b/pkgs/data/fonts/cozette/default.nix
index 724ce9741085..4f74f7d2d69a 100644
--- a/pkgs/data/fonts/cozette/default.nix
+++ b/pkgs/data/fonts/cozette/default.nix
@@ -2,11 +2,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "cozette";
-  version = "1.20.1";
+  version = "1.21.0";
 
   src = fetchzip {
     url = "https://github.com/slavfox/Cozette/releases/download/v.${version}/CozetteFonts-v-${builtins.replaceStrings ["."] ["-"] version}.zip";
-    hash = "sha256-5JODQhwKJRRBypAuVFulv9FiaVNchVi/TPb4HYQgvzk=";
+    hash = "sha256-rKkL5rZw9dUlnNWrHRicvHyDOM8VG3i3crHIJpJUejc=";
   };
 
   installPhase = ''
