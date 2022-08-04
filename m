From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] audacious-plugins: add qtx11extras
Date: Thu, 04 Aug 2022 23:51:07 +0000
Message-ID: <185165.patch.093021431be4@nixpkgs.nixlore.dev>
In-Reply-To: <185165@nixpkgs.nixlore.dev>
References: <185165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185165/commits/093021431be41e5026a5da041e68e079e1b94d87
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/audacious/plugins.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/audacious/plugins.nix b/pkgs/applications/audio/audacious/plugins.nix
index 3f0bcaca6422..902140465334 100644
--- a/pkgs/applications/audio/audacious/plugins.nix
+++ b/pkgs/applications/audio/audacious/plugins.nix
@@ -37,6 +37,7 @@
 , pkg-config
 , qtbase
 , qtmultimedia
+, qtx11extras
 , soxr
 , wavpack
 }:
@@ -92,6 +93,7 @@ stdenv.mkDerivation rec {
     neon
     qtbase
     qtmultimedia
+    qtx11extras
     soxr
     wavpack
     libopenmpt
