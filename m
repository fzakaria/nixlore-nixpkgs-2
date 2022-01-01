From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] GTK 4.x: change meson attribute
Date: Sat, 01 Jan 2022 16:32:42 +0000
Message-ID: <153082.patch.70ebb0051994@nixpkgs.nixlore.dev>
In-Reply-To: <153082@nixpkgs.nixlore.dev>
References: <153082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153082/commits/70ebb0051994bf7a48e0aeff0b3023fe8dc6c244
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meson 0.60 is the default now.
---
 pkgs/development/libraries/gtk/4.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index 99e3b9e969a9..4dbf33739939 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -6,7 +6,7 @@
 , gettext
 , graphene
 , gi-docgen
-, meson_0_60
+, meson
 , ninja
 , python3
 , makeWrapper
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
     gettext
     gobject-introspection
     makeWrapper
-    meson_0_60
+    meson
     ninja
     pkg-config
     python3
