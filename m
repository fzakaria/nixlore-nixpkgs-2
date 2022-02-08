From: =?utf-8?q?Marek_Pa=C5=9Bnikowski?= <mail@marekpasnikowski.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] include libsigcxx
Date: Tue, 08 Feb 2022 18:33:30 +0000
Message-ID: <158681.patch.1b5c0065f827@nixpkgs.nixlore.dev>
In-Reply-To: <158681@nixpkgs.nixlore.dev>
References: <158681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158681/commits/1b5c0065f8279d719810bd953ce5f4738b4cde24
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 058d469ef920c4da86e438995dae6db48724bd76)
---
 pkgs/applications/audio/easyeffects/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/easyeffects/default.nix b/pkgs/applications/audio/easyeffects/default.nix
index 98d76f083b93..0ce05cdcf293 100644
--- a/pkgs/applications/audio/easyeffects/default.nix
+++ b/pkgs/applications/audio/easyeffects/default.nix
@@ -12,6 +12,7 @@
 , libbs2b
 , libebur128
 , libsamplerate
+, libsigcxx
 , libsndfile
 , lilv
 , lsp-plugins
@@ -62,6 +63,7 @@ stdenv.mkDerivation rec {
     libbs2b
     libebur128
     libsamplerate
+    libsigcxx
     libsndfile
     lilv
     lv2
