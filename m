From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tautulli: remove maintainer csingley
Date: Thu, 22 Dec 2022 21:50:28 +0000
Message-ID: <207334.patch.cf48fd52483b@nixpkgs.nixlore.dev>
In-Reply-To: <207334@nixpkgs.nixlore.dev>
References: <207334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207334/commits/cf48fd52483b2753fa5271833c64ac8c6109701c
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tautulli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/tautulli/default.nix b/pkgs/servers/tautulli/default.nix
index b6b94c673cfc..e68cbf073e01 100644
--- a/pkgs/servers/tautulli/default.nix
+++ b/pkgs/servers/tautulli/default.nix
@@ -48,6 +48,6 @@ buildPythonApplication rec {
     homepage = "https://tautulli.com/";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ csingley rhoriguchi ];
+    maintainers = with maintainers; [ rhoriguchi ];
   };
 }
