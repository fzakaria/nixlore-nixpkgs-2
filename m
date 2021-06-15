From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] Ran fmt
Date: Tue, 15 Jun 2021 20:03:21 +0000
Message-ID: <126987.patch.3436f6b5e855@nixpkgs.nixlore.dev>
In-Reply-To: <126987@nixpkgs.nixlore.dev>
References: <126987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126987/commits/3436f6b5e8555881f7c444d55d02e609413aec6a
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/notify-updates.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/notify-updates.nix b/nixos/modules/tasks/notify-updates.nix
index cadff02740cf..9b22cd2908b8 100644
--- a/nixos/modules/tasks/notify-updates.nix
+++ b/nixos/modules/tasks/notify-updates.nix
@@ -4,7 +4,8 @@ with lib;
 
 let cfg = config.system.notifyUpdates;
 
-in {
+in
+{
   options = {
     system.notifyUpdates = {
 
@@ -88,10 +89,10 @@ in {
       '';
 
       startAt = cfg.dates;
-      
+
     };
 
-    systemd.timers.notify-updates.timerConfig.RandomizedDelaySec = 
+    systemd.timers.notify-updates.timerConfig.RandomizedDelaySec =
       cfg.randomizedDelaySec;
   };
 }
