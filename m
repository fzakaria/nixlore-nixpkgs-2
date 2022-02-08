From: =?utf-8?q?Marek_Pa=C5=9Bnikowski?= <mail@marekpasnikowski.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] fix libsigcxx version to libsigcxx30
Date: Tue, 08 Feb 2022 18:33:31 +0000
Message-ID: <158681.patch.c0dd0c6c183c@nixpkgs.nixlore.dev>
In-Reply-To: <158681@nixpkgs.nixlore.dev>
References: <158681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158681/commits/c0dd0c6c183c32ce5d7a540a8e1e0aa683d2295c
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
