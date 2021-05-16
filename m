From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/window-managers/qtile/default.nix
Date: Sun, 16 May 2021 16:22:12 +0000
Message-ID: <123257.patch.46d7bb063b86@nixpkgs.nixlore.dev>
In-Reply-To: <123257@nixpkgs.nixlore.dev>
References: <123257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123257/commits/46d7bb063b863c9ccd633023ab9bd1257b2cb0e8
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/window-managers/qtile/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
index e1378db6c12f..954e02420b5c 100644
--- a/pkgs/applications/window-managers/qtile/default.nix
+++ b/pkgs/applications/window-managers/qtile/default.nix
@@ -77,7 +77,7 @@ buildPythonApplication rec {
     pygobject3
     pyxdg
     setuptools
-    setuptools_scm
+    setuptools-scm
     xcffib
   ];
 
