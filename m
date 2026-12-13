From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drupal: 11.4.14 -> 12.0.0
Date: Sun, 13 Dec 2026 01:59:25 +0000
Message-ID: <601635.patch.fb6350ee6bdf@nixpkgs.nixlore.dev>
In-Reply-To: <601635@nixpkgs.nixlore.dev>
References: <601635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601635/commits/fb6350ee6bdf9641fcd93955b38a31a85d1e3fef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drupal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drupal/package.nix b/pkgs/by-name/dr/drupal/package.nix
index 8e3e79cac0f3..e7d9a7c52dbf 100644
--- a/pkgs/by-name/dr/drupal/package.nix
+++ b/pkgs/by-name/dr/drupal/package.nix
@@ -8,18 +8,18 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "drupal";
-  version = "11.4.14";
+  version = "12.0.0";
 
   src = fetchFromGitLab {
     domain = "git.drupalcode.org";
     owner = "project";
     repo = "drupal";
     tag = finalAttrs.version;
-    hash = "sha256-jh7S+Xe3wRW3ES/v75wWAnSglvB/80VGbylmh4BPPc4=";
+    hash = "sha256-xvX+ynU8WKQFO64pMDzZd42ojWDuydHBh+NAMczS6xQ=";
   };
 
   composerNoPlugins = false;
-  vendorHash = "sha256-VLcXYFx7qhPNrklFodlV3chZON42x62GInIQmqivAYk=";
+  vendorHash = "sha256-X6hsT6K2+eg2ePy+PXnv6F5zEzJZUnRDSk2NOUk2tSY=";
 
   passthru = {
     tests = {
