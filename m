From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component-packages
Date: Fri, 03 Mar 2023 00:07:48 +0000
Message-ID: <219268.patch.7d18bbcb7ccb@nixpkgs.nixlore.dev>
In-Reply-To: <219268@nixpkgs.nixlore.dev>
References: <219268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219268/commits/7d18bbcb7ccb11d75d9b4c7ecf266dd266d805f8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 6111c357490e..96f3cf7d8c5d 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -804,11 +804,12 @@
       esphome-dashboard-api
       fnvhash
       ifaddr
+      py-dormakaba-dkey
       pyserial
       pyudev
       sqlalchemy
       zeroconf
-    ]; # missing inputs: py-dormakaba-dkey
+    ];
     "dovado" = ps: with ps; [
     ]; # missing inputs: dovado
     "downloader" = ps: with ps; [
@@ -4453,6 +4454,7 @@
     "dlna_dms"
     "dnsip"
     "doorbird"
+    "dormakaba_dkey"
     "dsmr"
     "dsmr_reader"
     "dte_energy_bridge"
