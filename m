From: "Kid" <44045911+kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] man-db: add meta.mainProgram
Date: Sun, 18 Jul 2021 09:39:31 +0000
Message-ID: <130532.patch.c32d6f8cbdd7@nixpkgs.nixlore.dev>
In-Reply-To: <130532@nixpkgs.nixlore.dev>
References: <130532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130532/commits/c32d6f8cbdd747be8580052993b67af024cf3316
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/man-db/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
index 4ac11aa62c1b..9c8adc1d8d41 100644
--- a/pkgs/tools/misc/man-db/default.nix
+++ b/pkgs/tools/misc/man-db/default.nix
@@ -77,5 +77,6 @@ stdenv.mkDerivation rec {
     description = "An implementation of the standard Unix documentation system accessed using the man command";
     license = licenses.gpl2;
     platforms = lib.platforms.unix;
+    mainProgram = "man";
   };
 }
