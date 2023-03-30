From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] kaniko: remove superherointj as maintainer
Date: Thu, 30 Mar 2023 14:02:10 +0000
Message-ID: <223914.patch.a51fb98f7347@nixpkgs.nixlore.dev>
In-Reply-To: <223914@nixpkgs.nixlore.dev>
References: <223914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223914/commits/a51fb98f7347cfc1cca6902a24afbcfee75dad3e
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kaniko/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kaniko/default.nix b/pkgs/applications/networking/cluster/kaniko/default.nix
index 6bae7297917b..a34c8634e182 100644
--- a/pkgs/applications/networking/cluster/kaniko/default.nix
+++ b/pkgs/applications/networking/cluster/kaniko/default.nix
@@ -47,7 +47,7 @@ buildGoModule rec {
     homepage = "https://github.com/GoogleContainerTools/kaniko";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ jk superherointj ];
+    maintainers = with lib.maintainers; [ jk ];
     mainProgram = "executor";
   };
 }
