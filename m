From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] yle-dl: enable on unix
Date: Sun, 11 Oct 2020 00:22:33 +0000
Message-ID: <100191.patch.100ddc3fe7c2@nixpkgs.nixlore.dev>
In-Reply-To: <100191@nixpkgs.nixlore.dev>
References: <100191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100191/commits/100ddc3fe7c2b9cf9dd8c19c23d51c4c1e193bd3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @sikmir

Co-authored-by: Nikolay Korotkiy <sikmir@gmail.com>
---
 pkgs/tools/misc/yle-dl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/yle-dl/default.nix b/pkgs/tools/misc/yle-dl/default.nix
index 4e0f2787fdbe..40bf214f4630 100644
--- a/pkgs/tools/misc/yle-dl/default.nix
+++ b/pkgs/tools/misc/yle-dl/default.nix
@@ -24,6 +24,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://aajanki.github.io/yle-dl/";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ dezgeg SuperSandro2000 ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
