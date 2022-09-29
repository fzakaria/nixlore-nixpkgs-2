From: "Baron Leonardo" <mohamedayman.fcis@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update description of pkgs/desktops/xfce/panel-plugins/xfce4-time-out-plugin/default.nix
Date: Thu, 29 Sep 2022 08:15:30 +0000
Message-ID: <193477.patch.176727c2e794@nixpkgs.nixlore.dev>
In-Reply-To: <193477@nixpkgs.nixlore.dev>
References: <193477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193477/commits/176727c2e794f1bdbd7f61f5333ecacb9625b72b
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: José Romildo Malaquias <malaquias@gmail.com>
---
 .../xfce/panel-plugins/xfce4-time-out-plugin/default.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-time-out-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-time-out-plugin/default.nix
index 3a45d8d82373..6939dc42b31c 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-time-out-plugin/default.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-time-out-plugin/default.nix
@@ -13,7 +13,7 @@ mkXfceDerivation {
   ];
 
   meta = with lib; {
-    description = "Xfce panel plugin acts like pomodoro";
+    description = "Panel plug-in to take periodical breaks from the computer";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ ] ++ teams.xfce.members;
   };
