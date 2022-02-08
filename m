From: =?utf-8?q?Marek_Pa=C5=9Bnikowski?= <mail@marekpasnikowski.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] include libsigcxx
Date: Tue, 08 Feb 2022 14:26:46 +0000
Message-ID: <158626.patch.058d469ef920@nixpkgs.nixlore.dev>
In-Reply-To: <158626@nixpkgs.nixlore.dev>
References: <158626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158626/commits/058d469ef920c4da86e438995dae6db48724bd76
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/easyeffects/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/easyeffects/default.nix b/pkgs/applications/audio/easyeffects/default.nix
index 2f67579ade9c..61be4886c001 100644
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
