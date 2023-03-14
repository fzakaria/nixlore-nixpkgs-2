From: =?utf-8?q?Batuhan_Apayd=C4=B1n?= <batuhan.apaydin@trendyol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildkit: add developer-guy to maintainers list
Date: Tue, 14 Mar 2023 08:05:38 +0000
Message-ID: <221128.patch.f6005898a12f@nixpkgs.nixlore.dev>
In-Reply-To: <221128@nixpkgs.nixlore.dev>
References: <221128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221128/commits/f6005898a12f66a96674063cd7d5bae101284c55
X-GitHub-Login: developer-guy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Batuhan Apaydın <batuhan.apaydin@trendyol.com>
---
 pkgs/development/tools/buildkit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/buildkit/default.nix b/pkgs/development/tools/buildkit/default.nix
index b17e8d348d89..1455dc38e66f 100644
--- a/pkgs/development/tools/buildkit/default.nix
+++ b/pkgs/development/tools/buildkit/default.nix
@@ -23,7 +23,7 @@ buildGoModule rec {
     description = "Concurrent, cache-efficient, and Dockerfile-agnostic builder toolkit";
     homepage = "https://github.com/moby/buildkit";
     license = licenses.asl20;
-    maintainers = with maintainers; [ vdemeester marsam ];
+    maintainers = with maintainers; [ vdemeester marsam developer-guy ];
     mainProgram = "buildctl";
   };
 }
