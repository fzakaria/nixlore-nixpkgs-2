From: "cafkafk" <christinaafk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Added cafkafk to wpgtk maintainers
Date: Sat, 03 Sep 2022 13:51:43 +0000
Message-ID: <189605.patch.41519c5e32d1@nixpkgs.nixlore.dev>
In-Reply-To: <189605@nixpkgs.nixlore.dev>
References: <189605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189605/commits/41519c5e32d1840a5e4b206e2970a8ba7e71ff33
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/wpgtk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/wpgtk/default.nix b/pkgs/tools/X11/wpgtk/default.nix
index 4de5d47c91f6..1bdc5b0f49ba 100644
--- a/pkgs/tools/X11/wpgtk/default.nix
+++ b/pkgs/tools/X11/wpgtk/default.nix
@@ -49,6 +49,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/deviantfero/wpgtk";
     license = licenses.gpl2Only;
     platforms = platforms.linux;
-    maintainers = [ maintainers.melkor333 ];
+    maintainers = [ maintainers.melkor333 maintainers.cafkafk ];
   };
 }
