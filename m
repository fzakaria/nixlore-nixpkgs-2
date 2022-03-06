From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] visualvm: update meta.license
Date: Sun, 06 Mar 2022 23:21:52 +0000
Message-ID: <163077.patch.e0a7fdbc1e73@nixpkgs.nixlore.dev>
In-Reply-To: <163077@nixpkgs.nixlore.dev>
References: <163077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163077/commits/e0a7fdbc1e73bd48786f26b67a43422d44781b33
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gpl2ClasspathPlus` is a deprecated identifier ;
use separate license and exception ids instead.
---
 pkgs/development/tools/java/visualvm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/java/visualvm/default.nix b/pkgs/development/tools/java/visualvm/default.nix
index ee72bc62efae..7ddc4748cfb6 100644
--- a/pkgs/development/tools/java/visualvm/default.nix
+++ b/pkgs/development/tools/java/visualvm/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
       SE platform.
     '';
     homepage = "https://visualvm.github.io";
-    license = licenses.gpl2ClasspathPlus;
+    license = with licenses; [ gpl2Plus /* WITH */ classpath-exception ];
     platforms = platforms.all;
     maintainers = with maintainers; [ michalrus moaxcp ];
   };
