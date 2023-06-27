From: "Mohamed A. Elmeligy" <mohamedayman.fcis@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] Update default.nix
Date: Tue, 27 Jun 2023 12:17:06 +0000
Message-ID: <240110.patch.274b8c08dddc@nixpkgs.nixlore.dev>
In-Reply-To: <240110@nixpkgs.nixlore.dev>
References: <240110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240110/commits/274b8c08dddc3ee4809dc2318693e85c980765f8
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add xfce-polkit to xfce
---
 pkgs/desktops/xfce/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 5dc21338a72c..3e01e65abf26 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -69,6 +69,8 @@ makeScopeWithSplicing
 
       xfce4-appfinder = callPackage ./core/xfce4-appfinder { };
 
+      xfce-polkit = callPackage ./core/xfce-polkit { };
+
       xfce4-dev-tools = callPackage ./core/xfce4-dev-tools {
         mkXfceDerivation = self.mkXfceDerivation.override {
           xfce4-dev-tools = null;
