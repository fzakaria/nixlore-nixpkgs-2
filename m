From: "Baron Leonardo" <mohamedayman.fcis@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] remove whitespace
Date: Thu, 29 Sep 2022 08:15:29 +0000
Message-ID: <193477.patch.a9943078b30a@nixpkgs.nixlore.dev>
In-Reply-To: <193477@nixpkgs.nixlore.dev>
References: <193477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193477/commits/a9943078b30acdee3c45528b5cedeef216695feb
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 2051548f327f..0fce168b4f95 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -143,7 +143,7 @@ lib.makeScope pkgs.newScope (self: with self; {
   xfce4-sensors-plugin = callPackage ./panel-plugins/xfce4-sensors-plugin { };
 
   xfce4-systemload-plugin = callPackage ./panel-plugins/xfce4-systemload-plugin { };
-  
+
   xfce4-time-out-plugin = callPackage ./panel-plugins/xfce4-time-out-plugin { };
 
   xfce4-timer-plugin = callPackage ./panel-plugins/xfce4-timer-plugin { };
