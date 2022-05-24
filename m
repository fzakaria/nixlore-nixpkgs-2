From: "Mars" <mars@possums.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/25] Update pkgs/applications/window-managers/i3/rounded.nix
Date: Tue, 24 May 2022 00:38:36 +0000
Message-ID: <174215.patch.364d5c811177@nixpkgs.nixlore.dev>
In-Reply-To: <174215@nixpkgs.nixlore.dev>
References: <174215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174215/commits/364d5c8111778ac6406d0e21c1ec3566d3e76102
X-GitHub-Login: xorwyrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/window-managers/i3/rounded.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/i3/rounded.nix b/pkgs/applications/window-managers/i3/rounded.nix
index f5a6fcd9c517..bc48e21b1874 100644
--- a/pkgs/applications/window-managers/i3/rounded.nix
+++ b/pkgs/applications/window-managers/i3/rounded.nix
@@ -16,7 +16,7 @@ i3.overrideAttrs (oldAttrs: rec {
     homepage = "https://github.com/LinoBigatti/i3-rounded";
     maintainers = with maintainers; [ marsupialgutz ];
     license = licenses.bsd3;
-    platforms = platforms.linux ++ platforms.netbsd ++ platforms.openbsd;
+    platforms = platforms.unix;
 
     longDescription = ''
       i3-rounded is a fork of i3-gaps that adds rounding to window corners.
