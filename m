From: =?utf-8?q?Marek_Pa=C5=9Bnikowski?= <mail@marekpasnikowski.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] fix libsigcxx version to libsigcxx30
Date: Tue, 08 Feb 2022 18:37:12 +0000
Message-ID: <158684.patch.1a3899f4e2c2@nixpkgs.nixlore.dev>
In-Reply-To: <158684@nixpkgs.nixlore.dev>
References: <158684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158684/commits/1a3899f4e2c2c2ae428599524244ba388faeb83a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2798d25038ce30e58f1d5f1d862c4493a63d167b)
---
 pkgs/applications/audio/easyeffects/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/easyeffects/default.nix b/pkgs/applications/audio/easyeffects/default.nix
index 0ce05cdcf293..75a8a1d008b5 100644
--- a/pkgs/applications/audio/easyeffects/default.nix
+++ b/pkgs/applications/audio/easyeffects/default.nix
@@ -12,7 +12,7 @@
 , libbs2b
 , libebur128
 , libsamplerate
-, libsigcxx
+, libsigcxx30
 , libsndfile
 , lilv
 , lsp-plugins
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     libbs2b
     libebur128
     libsamplerate
-    libsigcxx
+    libsigcxx30
     libsndfile
     lilv
     lv2
