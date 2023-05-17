From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-desktop: Update to electron 24
Date: Wed, 17 May 2023 22:48:35 +0000
Message-ID: <232517.patch.782e3e7b6fa4@nixpkgs.nixlore.dev>
In-Reply-To: <232517@nixpkgs.nixlore.dev>
References: <232517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232517/commits/782e3e7b6fa46615b41a5a85662bb38af42e9af7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which is the version upstream pins for 1.11.30.

Fixes segfaults when used on wayland.

(cherry picked from commit 50ae4197431be77622999a27900a4f500049a57c)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6170ecee6d10..3a2c5c2e1d18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3945,7 +3945,7 @@ with pkgs;
 
   element-desktop = callPackage ../applications/networking/instant-messengers/element/element-desktop.nix {
     inherit (darwin.apple_sdk.frameworks) Security AppKit CoreServices;
-    electron = electron_23;
+    electron = electron_24;
   };
   element-desktop-wayland = writeScriptBin "element-desktop" ''
     #!/bin/sh
