From: "hloeffler" <hloeffler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aide: update metadata
Date: Mon, 19 Oct 2020 18:58:30 +0000
Message-ID: <101086.patch.82b7ed4fcbc5@nixpkgs.nixlore.dev>
In-Reply-To: <101086@nixpkgs.nixlore.dev>
References: <101086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101086/commits/82b7ed4fcbc5698f2a0984c73d1d584be6281a2f
X-GitHub-Login: hloeffler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/aide/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/aide/default.nix b/pkgs/tools/security/aide/default.nix
index 116ada633c6f..59b723207583 100644
--- a/pkgs/tools/security/aide/default.nix
+++ b/pkgs/tools/security/aide/default.nix
@@ -19,9 +19,9 @@ stdenv.mkDerivation rec {
     ];
 
   meta = with stdenv.lib; {
-    homepage = "http://aide.sourceforge.net/";
+    homepage = "https://aide.github.io/";
     description = "A file and directory integrity checker";
-    license = licenses.free;
+    license = licenses.gpl2Plus;
     maintainers = [ maintainers.tstrobel ];
     platforms = platforms.linux;
   };
