From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] musescore: Remove unneeded qt deps from buildInputs
Date: Thu, 13 Jul 2023 15:41:47 +0000
Message-ID: <243298.patch.3b32c6f516dd@nixpkgs.nixlore.dev>
In-Reply-To: <243298@nixpkgs.nixlore.dev>
References: <243298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243298/commits/3b32c6f516dd806348e2b2a4d0a5e9d078d7c9ce
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musescore/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
index 01be6ec7615a..1f3787712e3b 100644
--- a/pkgs/applications/audio/musescore/default.nix
+++ b/pkgs/applications/audio/musescore/default.nix
@@ -23,8 +23,6 @@
 , qtquickcontrols2
 , qtscript
 , qtsvg
-, qttools
-, qtwebengine
 , qtxmlpatterns
 , qtnetworkauth
 , qtx11extras
@@ -85,8 +83,6 @@ stdenv.mkDerivation rec {
     qtquickcontrols2
     qtscript
     qtsvg
-    qttools
-    qtwebengine
     qtxmlpatterns
     qtnetworkauth
     qtx11extras
