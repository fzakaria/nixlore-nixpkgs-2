From: "Simone Ruffini" <simone.ruffini@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: sha256
Date: Tue, 19 Jul 2022 04:29:14 +0000
Message-ID: <182041.patch.a0a396fdb76e@nixpkgs.nixlore.dev>
In-Reply-To: <182041@nixpkgs.nixlore.dev>
References: <182041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182041/commits/a0a396fdb76e07d5494a6426ff76054ef6e732a4
X-GitHub-Login: alex-courtis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/way-displays/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/wayland/way-displays/default.nix b/pkgs/tools/wayland/way-displays/default.nix
index 14dcd851429a..126f2a4ec9fb 100644
--- a/pkgs/tools/wayland/way-displays/default.nix
+++ b/pkgs/tools/wayland/way-displays/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     owner = "alex-courtis";
     repo = "way-displays";
     rev = "${version}";
-    sha256 = "sha256-5A0qZRpWw3Deo9cGqGULpQMoPCVh85cWE/wJ5XSbVJk=";
+    sha256 = "sha256-wrfRSJaVz0GjYxuIDvJ+16aaz+kRTtv0q5jN2IG4Uco=";
   };
 
   strictDeps = true;
