From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaniko: add jk as maintainer
Date: Mon, 27 Feb 2023 11:07:27 +0000
Message-ID: <218596.patch.1a24bd868c37@nixpkgs.nixlore.dev>
In-Reply-To: <218596@nixpkgs.nixlore.dev>
References: <218596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218596/commits/1a24bd868c3726c3118157fc906344bf070ea3c0
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As requested: https://github.com/NixOS/nixpkgs/pull/217850#pullrequestreview-1311428701
---
 pkgs/applications/networking/cluster/kaniko/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kaniko/default.nix b/pkgs/applications/networking/cluster/kaniko/default.nix
index ace2d3dee355..6bae7297917b 100644
--- a/pkgs/applications/networking/cluster/kaniko/default.nix
+++ b/pkgs/applications/networking/cluster/kaniko/default.nix
@@ -47,7 +47,7 @@ buildGoModule rec {
     homepage = "https://github.com/GoogleContainerTools/kaniko";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.superherointj ];
+    maintainers = with lib.maintainers; [ jk superherointj ];
     mainProgram = "executor";
   };
 }
