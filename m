From: "Robert Sand" <robert@pepzi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Remove pepzi from maintainers
Date: Wed, 19 Apr 2023 21:56:28 +0000
Message-ID: <227147.patch.c91edb196b85@nixpkgs.nixlore.dev>
In-Reply-To: <227147@nixpkgs.nixlore.dev>
References: <227147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227147/commits/c91edb196b8580afd3adca11614b4a6e985b83fe
X-GitHub-Login: pepzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/remote-utilities-viewer/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/remote/remote-utilities-viewer/default.nix b/pkgs/applications/networking/remote/remote-utilities-viewer/default.nix
index a6d7c667709a..0f5e39dba5c7 100644
--- a/pkgs/applications/networking/remote/remote-utilities-viewer/default.nix
+++ b/pkgs/applications/networking/remote/remote-utilities-viewer/default.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     description = "Remote Utilities Viewer for Linux";
     license = licenses.unfree;
     platforms = platforms.linux;
-    maintainers = [ pepzi ];
+    maintainers = [ ];
   };
 }
 
