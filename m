From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/games/vimgolf/default.nix
Date: Tue, 01 Feb 2022 04:25:16 +0000
Message-ID: <157642.patch.0c8d67761f1c@nixpkgs.nixlore.dev>
In-Reply-To: <157642@nixpkgs.nixlore.dev>
References: <157642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157642/commits/0c8d67761f1cfc01b0e5da32532393d3dab1fe2f
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/vimgolf/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/vimgolf/default.nix b/pkgs/games/vimgolf/default.nix
index 04f03c4f3cb1..2847ff7dd3bf 100644
--- a/pkgs/games/vimgolf/default.nix
+++ b/pkgs/games/vimgolf/default.nix
@@ -7,12 +7,11 @@ bundlerApp {
 
   passthru.updateScript = bundlerUpdateScript "vimgolf";
 
-  meta = with lib;
-    {
-      description = "A game that tests Vim efficiency";
-      homepage = "https://vimgolf.com";
-      license = licenses.mit;
-      maintainers = with maintainers; [ leungbk ];
-      platforms = platforms.unix;
-    };
+  meta = with lib; {
+    description = "A game that tests Vim efficiency";
+    homepage = "https://vimgolf.com";
+    license = licenses.mit;
+    maintainers = with maintainers; [ leungbk ];
+    platforms = platforms.unix;
+  };
 }
