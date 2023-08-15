From: "Ryan Housand" <rhousand@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] gickup: init at 0.10.17
Date: Tue, 15 Aug 2023 21:50:35 +0000
Message-ID: <249406.patch.d67ae70c18a6@nixpkgs.nixlore.dev>
In-Reply-To: <249406@nixpkgs.nixlore.dev>
References: <249406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249406/commits/d67ae70c18a6b74d66d26861eaa4731b63e522d9
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed sha256 to hash and vendorSha256 to vendorHash.
Removed period from end of description.
Added changelog url
---
 pkgs/tools/backup/gickup/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/backup/gickup/default.nix b/pkgs/tools/backup/gickup/default.nix
index d362d8bd5201..dd7f0c645c8c 100644
--- a/pkgs/tools/backup/gickup/default.nix
+++ b/pkgs/tools/backup/gickup/default.nix
@@ -11,14 +11,15 @@ buildGoModule rec {
     owner = "cooperspencer";
     repo = "gickup";
     rev = "v${version}";
-    sha256 = "sha256-tiQmb7bBWb99k23lS+d+YR14y4YeYPWqccl/2DLv7Dk=";
+    hash = "sha256-tiQmb7bBWb99k23lS+d+YR14y4YeYPWqccl/2DLv7Dk=";
   };
 
-  vendorSha256 = "sha256-DWGrs/ZKMKgVfwU7W+dktLELbW9Co7cmDy9pWVP5p2w=";
+  vendorHash = "sha256-DWGrs/ZKMKgVfwU7W+dktLELbW9Co7cmDy9pWVP5p2w=";
 
   meta = with lib; {
-    description = "Backup all your repositories with Ease.";
+    description = "Tool to backup repositories";
     homepage = "https://github.com/cooperspencer/gickup";
+    changelog = "https://github.com/cooperspencer/gickup/releases/tag/v${version}";
     maintainers = with maintainers; [ rhousand ];
     license = licenses.asl20;
   };
