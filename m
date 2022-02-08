From: =?utf-8?q?Marek_Pa=C5=9Bnikowski?= <mail@marekpasnikowski.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] include glibmm
Date: Tue, 08 Feb 2022 14:26:41 +0000
Message-ID: <158626.patch.38169d6abe47@nixpkgs.nixlore.dev>
In-Reply-To: <158626@nixpkgs.nixlore.dev>
References: <158626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158626/commits/38169d6abe4778c8198ccacb3dbdcecca130dc69
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, something still requires glibmm. Put it back in the inputs.
---
 pkgs/applications/audio/easyeffects/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/easyeffects/default.nix b/pkgs/applications/audio/easyeffects/default.nix
index 38615e2dc44e..d37e52f8b8b0 100644
--- a/pkgs/applications/audio/easyeffects/default.nix
+++ b/pkgs/applications/audio/easyeffects/default.nix
@@ -6,6 +6,7 @@
 , fftwFloat
 , fmt
 , glib
+, glibmm
 , gtk4
 , itstool
 , libadwaita
@@ -58,6 +59,7 @@ stdenv.mkDerivation rec {
     fftwFloat
     fmt
     glib
+    glibmm
     gtk4
     libadwaita
     libbs2b
