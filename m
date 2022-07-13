From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wkhtmltopdf-bin: add myself as maintainer
Date: Wed, 13 Jul 2022 22:00:55 +0000
Message-ID: <181407.patch.bb3f5dda652d@nixpkgs.nixlore.dev>
In-Reply-To: <181407@nixpkgs.nixlore.dev>
References: <181407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181407/commits/bb3f5dda652dd27880f26ceceedf6cccfe926650
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/wkhtmltopdf-bin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix b/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
index 2218d2528c03..166df83b63f7 100644
--- a/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
+++ b/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
@@ -93,7 +93,7 @@ stdenv.mkDerivation ({
       There is also a C library, if you're into that kind of thing.
     '';
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ nbr ];
+    maintainers = with maintainers; [ nbr kalbasit ];
     platforms = [ "x86_64-darwin" "x86_64-linux" ];
   };
 }
