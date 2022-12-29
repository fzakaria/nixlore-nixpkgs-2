From: "Mike" <62124625+michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: quasigod-io -> michaelBelsanti
Date: Thu, 29 Dec 2022 21:59:41 +0000
Message-ID: <208288.patch.1448a247c0ad@nixpkgs.nixlore.dev>
In-Reply-To: <208288@nixpkgs.nixlore.dev>
References: <208288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208288/commits/1448a247c0ad772df84feb64478988c8e00cbda6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated by GitHub account name, so I am updating myself in maintainer-list.nix to match.

(cherry picked from commit 5c4145698069cbabfe85509f7f6eec4dbc23d19f)
---
 maintainers/maintainer-list.nix                      | 12 ++++++------
 .../window-managers/picom/picom-jonaburg.nix         |  2 +-
 pkgs/tools/misc/nitch/default.nix                    |  2 +-
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b7c6d61f83a..b58d141e9eef 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9036,6 +9036,12 @@
     githubId = 1575834;
     name = "Michael Adler";
   };
+  michaelBelsanti = {
+    email = "mbels03@protonmail.com";
+    name = "Mike Belsanti";
+    github = "michaelBelsanti";
+    githubId = 62124625;
+  };
   michaelpj = {
     email = "michaelpj@gmail.com";
     github = "michaelpj";
@@ -15912,12 +15918,6 @@
     github = "zuzuleinen";
     githubId = 944919;
   };
-  quasigod-io = {
-    email = "quasigod-io@protonmail.com";
-    name = "Michael Belsanti";
-    github = "quasigod-io";
-    githubId = 62124625;
-  };
   waelwindows = {
     email = "waelwindows9922@gmail.com";
     github = "Waelwindows";
diff --git a/pkgs/applications/window-managers/picom/picom-jonaburg.nix b/pkgs/applications/window-managers/picom/picom-jonaburg.nix
index 9b018a281377..2c08a355dde8 100644
--- a/pkgs/applications/window-managers/picom/picom-jonaburg.nix
+++ b/pkgs/applications/window-managers/picom/picom-jonaburg.nix
@@ -13,6 +13,6 @@ picom.overrideAttrs (oldAttrs: rec {
   meta = with lib; {
     description = "A fork of picom featuring animations and improved rounded corners.";
     homepage = "https://github.com/jonaburg/picom";
-    maintainers = with maintainers; oldAttrs.meta.maintainers ++ [ quasigod-io ];
+    maintainers = with maintainers; oldAttrs.meta.maintainers ++ [ michaelBelsanti ];
   };
 })
diff --git a/pkgs/tools/misc/nitch/default.nix b/pkgs/tools/misc/nitch/default.nix
index 62a691f306e9..e06b7809a8fb 100644
--- a/pkgs/tools/misc/nitch/default.nix
+++ b/pkgs/tools/misc/nitch/default.nix
@@ -22,7 +22,7 @@ nimPackages.buildNimPackage rec {
     homepage = "https://github.com/unxsh/nitch";
     license = licenses.mit;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ quasigod-io ];
+    maintainers = with maintainers; [ michaelBelsanti ];
     mainProgram = "nitch";
   };
 }
