From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-productivity: bump electron version
Date: Wed, 09 Nov 2022 18:00:16 +0000
Message-ID: <200416.patch.66f4b2e97ffd@nixpkgs.nixlore.dev>
In-Reply-To: <200416@nixpkgs.nixlore.dev>
References: <200416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200416/commits/66f4b2e97ffd845b039e95003f9f031bf9f739ed
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The electron version was fixed to 17.4.1 which is now EOL.
---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b0aa2ab4f9f3..9cf4b1ca10a2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29311,9 +29311,7 @@ with pkgs;
 
   streamdeck-ui = libsForQt5.callPackage ../applications/misc/streamdeck-ui { };
 
-  super-productivity = callPackage ../applications/office/super-productivity {
-    electron = electron_17;
-  };
+  super-productivity = callPackage ../applications/office/super-productivity { };
 
   wlroots = wlroots_0_15;
   wlroots_0_14 = callPackage ../development/libraries/wlroots/0.14.nix { };
