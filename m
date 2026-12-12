From: "AiroPi" <47398145+AiroPi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsapp-for-mac: 2.26.40.20 -> 2.26.48.19
Date: Sat, 12 Dec 2026 19:37:58 +0000
Message-ID: <601492.patch.1cc90a66d0d8@nixpkgs.nixlore.dev>
In-Reply-To: <601492@nixpkgs.nixlore.dev>
References: <601492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601492/commits/1cc90a66d0d80925a9437ae14db33126d353906c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 73f45f9db065cab91e5e3d15aedcde115339f990)
---
 pkgs/by-name/wh/whatsapp-for-mac/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whatsapp-for-mac/package.nix b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
index ab5d0b77af7c..d0c90ad8d25b 100644
--- a/pkgs/by-name/wh/whatsapp-for-mac/package.nix
+++ b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "whatsapp-for-mac";
-  version = "2.26.40.20";
+  version = "2.26.48.19";
 
   src = fetchzip {
     extension = "zip";
     name = "WhatsApp.app";
     url = "https://web.whatsapp.com/desktop/mac_native/release/?version=${finalAttrs.version}&extension=zip&configuration=Release&branch=master";
-    hash = "sha256-WN2mOYL/rQgStXIgV4YqC8mGAKdQXPY0a4qeawnnJjA=";
+    hash = "sha256-om+4+Z6G1D2BsqGY3ZaTWDPlr3a5mIzsHZjydEL2EJw=";
   };
 
   dontConfigure = true;
