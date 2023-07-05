From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: update component-packages
Date: Wed, 05 Jul 2023 18:42:17 +0000
Message-ID: <241742.patch.5d03bfae2d49@nixpkgs.nixlore.dev>
In-Reply-To: <241742@nixpkgs.nixlore.dev>
References: <241742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241742/commits/5d03bfae2d4986557844968aa69e2a2a5de2e72a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 390f88c16357..a324706fef16 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2011,8 +2011,9 @@
     "keyboard" = ps: with ps; [
     ]; # missing inputs: pyuserinput
     "keyboard_remote" = ps: with ps; [
+      asyncinotify
       evdev
-    ]; # missing inputs: asyncinotify
+    ];
     "keymitt_ble" = ps: with ps; [
       pymicrobot
       aioesphomeapi
