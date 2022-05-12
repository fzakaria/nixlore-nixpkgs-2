From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update plasma5.nix
Date: Thu, 12 May 2022 23:10:25 +0000
Message-ID: <172777.patch.31e387351118@nixpkgs.nixlore.dev>
In-Reply-To: <172777@nixpkgs.nixlore.dev>
References: <172777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172777/commits/31e38735111845ec24daf55a163873e0228c07cc
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/plasma5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 1bd3e35c3238..ebe720736362 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -261,7 +261,7 @@ in
       '';
 
       environment.systemPackages =
-        with plasma5;
+        with plasma5; with kdeFrameworks;
         [
           frameworkintegration
           kactivities
@@ -454,7 +454,7 @@ in
       services.xserver.displayManager.defaultSession = mkDefault "plasma";
 
       environment.systemPackages =
-        with plasma5;
+        with plasma5; with kdeFrameworks;
         [
           ksystemstats
           kinfocenter
