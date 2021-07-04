From: "Peter Ferenczy" <ggpeti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firewall: document log location
Date: Sun, 04 Jul 2021 13:02:52 +0000
Message-ID: <129243.patch.3a2659facf60@nixpkgs.nixlore.dev>
In-Reply-To: <129243@nixpkgs.nixlore.dev>
References: <129243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129243/commits/3a2659facf609d7449d389ac5daff7d6eb43e085
X-GitHub-Login: ggPeti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivated by not finding the firewall log messages for an annoyingly long time.
---
 nixos/modules/services/networking/firewall.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index cdc3a172ea70..f982621e2328 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -339,6 +339,8 @@ in
         description =
           ''
             Whether to log rejected or dropped incoming connections.
+            Note: The logs are found in the kernel logs, i.e. dmesg
+            or journalctl -k.
           '';
       };
 
@@ -350,6 +352,8 @@ in
             Whether to log all rejected or dropped incoming packets.
             This tends to give a lot of log messages, so it's mostly
             useful for debugging.
+            Note: The logs are found in the kernel logs, i.e. dmesg
+            or journalctl -k.
           '';
       };
 
