From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] unzip: Set meta.mainProgram
Date: Wed, 23 Aug 2023 21:58:05 +0000
Message-ID: <251049.patch.0c17bb9a3ac1@nixpkgs.nixlore.dev>
In-Reply-To: <251049@nixpkgs.nixlore.dev>
References: <251049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251049/commits/0c17bb9a3ac159d2c030b3ba236a4eadf0f02ac0
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/unzip/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/archivers/unzip/default.nix b/pkgs/tools/archivers/unzip/default.nix
index b0a4484e87f37..ab37ef98c0bde 100644
--- a/pkgs/tools/archivers/unzip/default.nix
+++ b/pkgs/tools/archivers/unzip/default.nix
@@ -102,5 +102,6 @@ stdenv.mkDerivation rec {
     description = "An extraction utility for archives compressed in .zip format";
     license = lib.licenses.free; # http://www.info-zip.org/license.html
     platforms = lib.platforms.all;
+    mainProgram = "unzip";
   };
 }
