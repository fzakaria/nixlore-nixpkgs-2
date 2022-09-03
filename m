From: "Nash Pillai" <nash.pillai@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] qtile: remove trailing whitespace
Date: Sat, 03 Sep 2022 06:21:02 +0000
Message-ID: <189551.patch.3d5407e679b9@nixpkgs.nixlore.dev>
In-Reply-To: <189551@nixpkgs.nixlore.dev>
References: <189551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189551/commits/3d5407e679b93556edd57ce6fda17620333b13cb
X-GitHub-Login: nash-pillai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/qtile/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
index ba4c71be74f9..686921c61a17 100644
--- a/pkgs/applications/window-managers/qtile/default.nix
+++ b/pkgs/applications/window-managers/qtile/default.nix
@@ -38,7 +38,7 @@ let
       substituteInPlace libqtile/backend/x11/xcursors.py \
         --replace libxcb-cursor.so.0 ${xcbutilcursor.out}/lib/libxcb-cursor.so.0
     '';
-    
+
     preBuild = ''
       ./scripts/ffibuild
     '';
