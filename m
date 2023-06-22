From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goocanvas3: fix cross
Date: Thu, 22 Jun 2023 09:58:10 +0000
Message-ID: <239160.patch.03260b88e94c@nixpkgs.nixlore.dev>
In-Reply-To: <239160@nixpkgs.nixlore.dev>
References: <239160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239160/commits/03260b88e94c4e87ce11b11317a610524f6bdab3
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/goocanvas/3.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/goocanvas/3.x.nix b/pkgs/development/libraries/goocanvas/3.x.nix
index 8a07f31b818d..5f6269728d1b 100644
--- a/pkgs/development/libraries/goocanvas/3.x.nix
+++ b/pkgs/development/libraries/goocanvas/3.x.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     gettext
     gobject-introspection
     gtk-doc
-    python3
+    python3.pythonForBuild
   ];
 
   buildInputs = [
