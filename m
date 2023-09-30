From: "offset---cyan" <offsetcyan@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] guile-goblins: update maintainers
Date: Sat, 30 Sep 2023 14:40:26 +0000
Message-ID: <258210.patch.98e6102edb08@nixpkgs.nixlore.dev>
In-Reply-To: <258210@nixpkgs.nixlore.dev>
References: <258210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258210/commits/98e6102edb081400478d24ef7d0f35abfba92b5a
X-GitHub-Login: offsetcyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-goblins/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gu/guile-goblins/package.nix b/pkgs/by-name/gu/guile-goblins/package.nix
index 6f05dfa5c1ad..5b1b5a797927 100644
--- a/pkgs/by-name/gu/guile-goblins/package.nix
+++ b/pkgs/by-name/gu/guile-goblins/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     description = "Spritely Goblins for Guile";
     homepage = "https://spritely.institute/goblins/";
     license = licenses.asl20;
-    maintainers = with maintainers; [ grxnola ];
+    maintainers = with maintainers; [ offsetcyan ];
     platforms = guile.meta.platforms;
   };
 }
