From: =?utf-8?q?Marek_Pa=C5=9Bnikowski?= <mail@marekpasnikowski.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] transfer tbb to buildInputs
Date: Tue, 08 Feb 2022 18:37:09 +0000
Message-ID: <158684.patch.c7b56439e25e@nixpkgs.nixlore.dev>
In-Reply-To: <158684@nixpkgs.nixlore.dev>
References: <158684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158684/commits/c7b56439e25e2d7fdad7a1b36c272eed3c4ebc32
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b40fe615576a8aa0051b938e6bfbe13d2f1e7be8)
---
 pkgs/applications/audio/easyeffects/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/easyeffects/default.nix b/pkgs/applications/audio/easyeffects/default.nix
index 97761d903155..e10bcc278ed3 100644
--- a/pkgs/applications/audio/easyeffects/default.nix
+++ b/pkgs/applications/audio/easyeffects/default.nix
@@ -50,7 +50,6 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     python3
-    tbb
     wrapGAppsHook4
   ];
 
@@ -71,6 +70,7 @@ stdenv.mkDerivation rec {
     rnnoise
     rubberband
     speexdsp
+    tbb
     zita-convolver
   ];
 
