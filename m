From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wallutils: 5.12.5 -> 5.12.7
Date: Wed, 17 May 2023 02:48:20 +0000
Message-ID: <232331.patch.37c3fa046144@nixpkgs.nixlore.dev>
In-Reply-To: <232331@nixpkgs.nixlore.dev>
References: <232331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232331/commits/37c3fa046144112b6476ccc118482f4ce2ef02be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/wallutils/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/graphics/wallutils/default.nix b/pkgs/tools/graphics/wallutils/default.nix
index 6479dba2493f..796baa25b0bf 100644
--- a/pkgs/tools/graphics/wallutils/default.nix
+++ b/pkgs/tools/graphics/wallutils/default.nix
@@ -13,16 +13,16 @@
 
 buildGoModule rec {
   pname = "wallutils";
-  version = "5.12.5";
+  version = "5.12.7";
 
   src = fetchFromGitHub {
     owner = "xyproto";
     repo = "wallutils";
     rev = version;
-    hash = "sha256-qC+AF+NFXSrUZAYaiFPwvfZtsAGhKE4XFDOUcfXUAbM=";
+    hash = "sha256-7UqZr/DEiHDgg3XwvsKk/gc6FNtLh3aj5NWVz/A3J4o=";
   };
 
-  vendorSha256 = null;
+  vendorHash = null;
 
   patches = [
     ./000-add-nixos-dirs-to-default-wallpapers.patch
