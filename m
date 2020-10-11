From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] yle-dl: Add SuperSandro2000 as maintainer
Date: Sun, 11 Oct 2020 00:22:32 +0000
Message-ID: <100191.patch.8292473606b0@nixpkgs.nixlore.dev>
In-Reply-To: <100191@nixpkgs.nixlore.dev>
References: <100191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100191/commits/8292473606b094fdaa00036bc1006696400593b0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/yle-dl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/yle-dl/default.nix b/pkgs/tools/misc/yle-dl/default.nix
index 2c2165ef5621..4e0f2787fdbe 100644
--- a/pkgs/tools/misc/yle-dl/default.nix
+++ b/pkgs/tools/misc/yle-dl/default.nix
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication rec {
     description = "Downloads videos from Yle (Finnish Broadcasting Company) servers";
     homepage = "https://aajanki.github.io/yle-dl/";
     license = licenses.gpl3Plus;
-    maintainers = [ maintainers.dezgeg ];
+    maintainers = with maintainers; [ dezgeg SuperSandro2000 ];
     platforms = platforms.linux;
   };
 }
