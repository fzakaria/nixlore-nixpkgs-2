From: "Spider" <47575252+Spider1x0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Wooting-udev-rules: add rules for all keyboards
Date: Tue, 21 Feb 2023 23:10:30 +0000
Message-ID: <217586.patch.6479d423c379@nixpkgs.nixlore.dev>
In-Reply-To: <217586@nixpkgs.nixlore.dev>
References: <217586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217586/commits/6479d423c379882fdf5c41ffea2e4445322b8013
X-GitHub-Login: Spider1x0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following commit contains the full updated udev rules for all the current Wooting Keyboards
source: https://help.wooting.io/en/article/wootility-configuring-device-access-for-wootility-under-linux-udev-rules-r6lb2o/
---
 pkgs/os-specific/linux/wooting-udev-rules/wooting.rules | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/wooting-udev-rules/wooting.rules b/pkgs/os-specific/linux/wooting-udev-rules/wooting.rules
index 3c7414ecf596..a243f68ed133 100644
--- a/pkgs/os-specific/linux/wooting-udev-rules/wooting.rules
+++ b/pkgs/os-specific/linux/wooting-udev-rules/wooting.rules
@@ -20,6 +20,7 @@ SUBSYSTEM=="usb", ATTRS{idVendor}=="31e3", ATTRS{idProduct}=="1101", MODE:="0660
 SUBSYSTEM=="hidraw", ATTRS{idVendor}=="31e3", ATTRS{idProduct}=="1102", MODE:="0660", GROUP="input"
 SUBSYSTEM=="usb", ATTRS{idVendor}=="31e3", ATTRS{idProduct}=="1102", MODE:="0660", GROUP="input"
 
+
 # Wooting Two
 SUBSYSTEM=="hidraw", ATTRS{idVendor}=="31e3", ATTRS{idProduct}=="1200", MODE:="0660", GROUP="input"
 SUBSYSTEM=="usb", ATTRS{idVendor}=="31e3", ATTRS{idProduct}=="1200", MODE:="0660", GROUP="input"
