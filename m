From: =?utf-8?q?Batuhan_Apayd=C4=B1n?= <batuhan.apaydin@trendyol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goreleaser: add developer-guy to maintainers list
Date: Tue, 07 Mar 2023 08:10:04 +0000
Message-ID: <219949.patch.a76b5ced8b75@nixpkgs.nixlore.dev>
In-Reply-To: <219949@nixpkgs.nixlore.dev>
References: <219949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219949/commits/a76b5ced8b75f6b3767d6a0349abc5a8b5efb777
X-GitHub-Login: developer-guy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Batuhan Apaydın <batuhan.apaydin@trendyol.com>
---
 pkgs/tools/misc/goreleaser/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/goreleaser/default.nix b/pkgs/tools/misc/goreleaser/default.nix
index 87340e02a0cc..f4c2a0d06c4a 100644
--- a/pkgs/tools/misc/goreleaser/default.nix
+++ b/pkgs/tools/misc/goreleaser/default.nix
@@ -26,7 +26,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Deliver Go binaries as fast and easily as possible";
     homepage = "https://goreleaser.com";
-    maintainers = with maintainers; [ c0deaddict endocrimes sarcasticadmin techknowlogick caarlos0 ];
+    maintainers = with maintainers; [ c0deaddict endocrimes sarcasticadmin techknowlogick developer-guy caarlos0 ];
     license = licenses.mit;
   };
 }
