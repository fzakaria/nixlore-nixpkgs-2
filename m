From: "Mars" <mars@possums.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/25] Update rounded.nix
Date: Tue, 24 May 2022 00:38:37 +0000
Message-ID: <174215.patch.8b9dbcc6a3f3@nixpkgs.nixlore.dev>
In-Reply-To: <174215@nixpkgs.nixlore.dev>
References: <174215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174215/commits/8b9dbcc6a3f38846d92fa127bebc2ec2055fbbfc
X-GitHub-Login: xorwyrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/rounded.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/window-managers/i3/rounded.nix b/pkgs/applications/window-managers/i3/rounded.nix
index bc48e21b1874..cbf2b540fadd 100644
--- a/pkgs/applications/window-managers/i3/rounded.nix
+++ b/pkgs/applications/window-managers/i3/rounded.nix
@@ -2,12 +2,12 @@
 
 i3.overrideAttrs (oldAttrs: rec {
   pname = "i3-rounded";
-  version = "524c9f7b50f8c540b2ae3480b242c30d8775f98e";
+  version = "unstable-4.20.1";
 
   src = fetchFromGitHub {
     owner = "LinoBigatti";
     repo = "i3-rounded";
-    rev = version;
+    rev = "524c9f7b50f8c540b2ae3480b242c30d8775f98e";
     sha256 = "0y7m1s1y8f9vgkp7byi33js8n4rigiykd71s936i5d4rwlzrxiwm";
   };
 
@@ -17,11 +17,5 @@ i3.overrideAttrs (oldAttrs: rec {
     maintainers = with maintainers; [ marsupialgutz ];
     license = licenses.bsd3;
     platforms = platforms.unix;
-
-    longDescription = ''
-      i3-rounded is a fork of i3-gaps that adds rounding to window corners.
-      It was originally made by resloved and this repo strives to keep it
-      (hopefully) up to date.
-    '';
   };
 })
