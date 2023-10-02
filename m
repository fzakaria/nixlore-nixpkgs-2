From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qtile: add iwlib as a build input
Date: Mon, 02 Oct 2023 03:10:46 +0000
Message-ID: <258510.patch.e6241c8e4085@nixpkgs.nixlore.dev>
In-Reply-To: <258510@nixpkgs.nixlore.dev>
References: <258510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258510/commits/e6241c8e40854a187c50916c350c99407beb9075
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is used for the wlan widget
---
 pkgs/development/python-modules/qtile/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index d8c610eff71b..7e6d4a826eeb 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -5,6 +5,7 @@
 , dbus-next
 , dbus-python
 , glib
+, iwlib
 , libdrm
 , libinput
 , libxkbcommon
@@ -68,6 +69,7 @@ buildPythonPackage rec {
     (cairocffi.override { withXcffib = true; })
     dbus-next
     dbus-python
+    iwlib
     mpd2
     psutil
     pulsectl-asyncio
