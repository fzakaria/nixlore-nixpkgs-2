From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] prisma-engines: add myself to maintainers
Date: Wed, 29 Mar 2023 06:18:58 +0000
Message-ID: <223700.patch.83a0976fd427@nixpkgs.nixlore.dev>
In-Reply-To: <223700@nixpkgs.nixlore.dev>
References: <223700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223700/commits/83a0976fd427e507bdebe88affbb088033073eec
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/prisma-engines/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
index b088aa0dc07f..dcafb119be30 100644
--- a/pkgs/development/tools/database/prisma-engines/default.nix
+++ b/pkgs/development/tools/database/prisma-engines/default.nix
@@ -75,7 +75,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://www.prisma.io/";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ pamplemousse pimeys tomhoule ];
+    maintainers = with maintainers; [ pamplemousse pimeys tomhoule ivan ];
   };
 }
 
