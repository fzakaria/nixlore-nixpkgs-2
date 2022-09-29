From: "Baron Leonardo" <mohamedayman.fcis@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] add reference to `xfce4-time-out-plugin`
Date: Thu, 29 Sep 2022 08:15:28 +0000
Message-ID: <193477.patch.09cef68260ac@nixpkgs.nixlore.dev>
In-Reply-To: <193477@nixpkgs.nixlore.dev>
References: <193477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193477/commits/09cef68260ac111038c80b4e3cd4a7f2f59a4171
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 294ecc6188c0..2051548f327f 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -143,6 +143,8 @@ lib.makeScope pkgs.newScope (self: with self; {
   xfce4-sensors-plugin = callPackage ./panel-plugins/xfce4-sensors-plugin { };
 
   xfce4-systemload-plugin = callPackage ./panel-plugins/xfce4-systemload-plugin { };
+  
+  xfce4-time-out-plugin = callPackage ./panel-plugins/xfce4-time-out-plugin { };
 
   xfce4-timer-plugin = callPackage ./panel-plugins/xfce4-timer-plugin { };
 
