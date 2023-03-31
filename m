From: "IndeedNotJames" <git@indeednotjames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gops: 0.3.25 -> 0.3.27
Date: Fri, 31 Mar 2023 18:05:19 +0000
Message-ID: <224105.patch.81419809dfe3@nixpkgs.nixlore.dev>
In-Reply-To: <224105@nixpkgs.nixlore.dev>
References: <224105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224105/commits/81419809dfe36a8d9f72d22095c6b1364d51174a
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/google/gops/releases/tag/v0.3.27
https://github.com/google/gops/releases/tag/v0.3.26
diff: https://github.com/google/gops/compare/v0.3.25...v0.3.27
---
 pkgs/development/tools/gops/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/gops/default.nix b/pkgs/development/tools/gops/default.nix
index 3804368d20fe..a74d0a9d08c9 100644
--- a/pkgs/development/tools/gops/default.nix
+++ b/pkgs/development/tools/gops/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "gops";
-  version = "0.3.25";
+  version = "0.3.27";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "gops";
     rev = "v${version}";
-    sha256 = "sha256-y2T+v4EafiVuyRiuQdNDECc06e5eHtquvGA9ugW55Bs=";
+    sha256 = "sha256-F1/1wMO2lQ4v2+r3FPzaxCkL2lW+COgxy4fjv6+p7AY=";
   };
 
-  vendorSha256 = null;
+  vendorHash = "sha256-ea+1AV0WzaQiDHyAUsm0rd/bznehG9UtmB1ubgHrOGM=";
 
   preCheck = "export HOME=$(mktemp -d)";
 
