From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Thu, 12 May 2022 23:10:26 +0000
Message-ID: <172777.patch.44a7bc0b06bb@nixpkgs.nixlore.dev>
In-Reply-To: <172777@nixpkgs.nixlore.dev>
References: <172777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172777/commits/44a7bc0b06bb61a5846fa262510447d3b14c46e6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Thomas Tuegel <ttuegel@mailbox.org>
---
 nixos/modules/services/x11/desktop-managers/plasma5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index ebe720736362..88deba62ad24 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -261,7 +261,7 @@ in
       '';
 
       environment.systemPackages =
-        with plasma5; with kdeFrameworks;
+        with plasma5; with kdeGear; with kdeFrameworks;
         [
           frameworkintegration
           kactivities
@@ -454,7 +454,7 @@ in
       services.xserver.displayManager.defaultSession = mkDefault "plasma";
 
       environment.systemPackages =
-        with plasma5; with kdeFrameworks;
+        with plasma5; with kdeGear; with kdeFrameworks;
         [
           ksystemstats
           kinfocenter
