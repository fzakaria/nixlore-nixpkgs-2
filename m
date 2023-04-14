From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] qc: improve ldflags
Date: Fri, 14 Apr 2023 13:52:32 +0000
Message-ID: <226157.patch.e91c392b0266@nixpkgs.nixlore.dev>
In-Reply-To: <226157@nixpkgs.nixlore.dev>
References: <226157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226157/commits/e91c392b026612656b4c54560950f1ca1b782075
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/qc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/qc/default.nix b/pkgs/development/tools/qc/default.nix
index 4f5ca4c14820..1b13ff03c1fc 100644
--- a/pkgs/development/tools/qc/default.nix
+++ b/pkgs/development/tools/qc/default.nix
@@ -14,7 +14,7 @@ buildGoModule rec {
   vendorSha256 = "sha256-7t5rQliLm6pMUHhtev/kNrQ7AOvmA/rR93SwNQhov6o=";
 
   ldflags = [
-    "-s -w -X github.com/qownnotes/qc/cmd.version=${version}"
+    "-s" "-w" "-X=github.com/qownnotes/qc/cmd.version=${version}"
   ];
 
   doCheck = false;
