From: "TredwellGit" <tredwell@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-desktop: update electron_13 -> electron_15
Date: Thu, 03 Feb 2022 19:46:09 +0000
Message-ID: <158030.patch.6a8987365ba8@nixpkgs.nixlore.dev>
In-Reply-To: <158030@nixpkgs.nixlore.dev>
References: <158030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158030/commits/6a8987365ba802a49ddac1e28fdceac530d83492
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vector-im/element-desktop/blob/v1.10.1/package.json#L64
(cherry picked from commit 2571561c50fa86155fb153da0c52005c1a4d5dfe)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef3e2bc4257c..04db63d0fd62 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2857,7 +2857,7 @@ with pkgs;
 
   element-desktop = callPackage ../applications/networking/instant-messengers/element/element-desktop.nix {
     inherit (darwin.apple_sdk.frameworks) Security AppKit CoreServices;
-    electron = electron_13;
+    electron = electron_15;
   };
   element-desktop-wayland = element-desktop.override {
     useWayland = true;
