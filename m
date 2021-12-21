From: "JST" <steinbach_j@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pyradio: add j-steinbach as maintainer
Date: Tue, 21 Dec 2021 15:05:42 +0000
Message-ID: <151584.patch.920bc25c94a8@nixpkgs.nixlore.dev>
In-Reply-To: <151584@nixpkgs.nixlore.dev>
References: <151584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151584/commits/920bc25c94a844287f3f070cb6973c1a11433b05
X-GitHub-Login: j-steinbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pyradio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/pyradio/default.nix b/pkgs/applications/audio/pyradio/default.nix
index 52dce5b2f02a..925f20593273 100644
--- a/pkgs/applications/audio/pyradio/default.nix
+++ b/pkgs/applications/audio/pyradio/default.nix
@@ -28,6 +28,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "http://www.coderholic.com/pyradio/";
     description = "Curses based internet radio player";
     license = licenses.mit;
-    maintainers = with maintainers; [ contrun ];
+    maintainers = with maintainers; [ contrun j-steinbach ];
   };
 }
