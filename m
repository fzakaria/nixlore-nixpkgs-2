From: "Infinitive Witch" <infinitivewitch@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] komikku: add infinitivewitch as maintainer
Date: Sun, 19 Mar 2023 00:15:02 +0000
Message-ID: <221923.patch.fb5d78ff00be@nixpkgs.nixlore.dev>
In-Reply-To: <221923@nixpkgs.nixlore.dev>
References: <221923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221923/commits/fb5d78ff00be6c92d359188b9cd2a3b15500dd99
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/komikku/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/komikku/default.nix b/pkgs/applications/graphics/komikku/default.nix
index c76e4458fc69..fcdac2aa0626 100644
--- a/pkgs/applications/graphics/komikku/default.nix
+++ b/pkgs/applications/graphics/komikku/default.nix
@@ -89,6 +89,6 @@ python3.pkgs.buildPythonApplication rec {
     description = "Manga reader for GNOME";
     homepage = "https://valos.gitlab.io/Komikku/";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ chuangzhu ];
+    maintainers = with maintainers; [ chuangzhu infinitivewitch ];
   };
 }
