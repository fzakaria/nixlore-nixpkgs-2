From: "Jan Solanti" <jhs@psonet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire: 0.3.35 -> 0.3.36
Date: Mon, 20 Sep 2021 06:27:43 +0000
Message-ID: <138606.patch.701e0a55b026@nixpkgs.nixlore.dev>
In-Reply-To: <138606@nixpkgs.nixlore.dev>
References: <138606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138606/commits/701e0a55b026b3030381e4fe874ba398ef5d0e2c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 996b51ee8569d7042ba1d92d87a51e9bf90e73b5)
---
 .../desktops/pipewire/bluez-hardware.conf.json       | 12 ++++++++++++
 pkgs/development/libraries/pipewire/default.nix      |  4 ++--
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/desktops/pipewire/bluez-hardware.conf.json b/nixos/modules/services/desktops/pipewire/bluez-hardware.conf.json
index a02cf13aa654..e5e7517e38d4 100644
--- a/nixos/modules/services/desktops/pipewire/bluez-hardware.conf.json
+++ b/nixos/modules/services/desktops/pipewire/bluez-hardware.conf.json
@@ -51,6 +51,18 @@
     {
       "name": "JBL LIVE650BTNC"
     },
+    {
+      "name": "Motorola DC800",
+      "no-features": [
+        "sbc-xq"
+      ]
+    },
+    {
+      "name": "Motorola S305",
+      "no-features": [
+        "sbc-xq"
+      ]
+    },
     {
       "name": "Soundcore Life P2-L",
       "no-features": [
diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 0481304997f0..85dd7bfbff25 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -58,7 +58,7 @@ let
 
   self = stdenv.mkDerivation rec {
     pname = "pipewire";
-    version = "0.3.35";
+    version = "0.3.36";
 
     outputs = [
       "out"
@@ -77,7 +77,7 @@ let
       owner = "pipewire";
       repo = "pipewire";
       rev = version;
-      sha256 = "sha256-cGH0Hd4c4KLyynMb3LIwElwHD99apNiI40SwZC3KG/s=";
+      sha256 = "sha256-kwoffB0Hi84T4Q0NaxLxsCyPV4R0LayX9kHmXU/vRPA=";
     };
 
     patches = [
