From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zigbee2mqtt: 1.28.0 -> 1.28.2
Date: Wed, 02 Nov 2022 18:56:37 +0000
Message-ID: <199207.patch.447fc9545c24@nixpkgs.nixlore.dev>
In-Reply-To: <199207@nixpkgs.nixlore.dev>
References: <199207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199207/commits/447fc9545c246e29f510fa98d52f25d0aa4d7f1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/zigbee2mqtt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/zigbee2mqtt/default.nix b/pkgs/servers/zigbee2mqtt/default.nix
index fe189e9ab407..9ce03948cd92 100644
--- a/pkgs/servers/zigbee2mqtt/default.nix
+++ b/pkgs/servers/zigbee2mqtt/default.nix
@@ -3,14 +3,14 @@ let
   package = (import ./node.nix { inherit pkgs; inherit (stdenv.hostPlatform) system; }).package;
 in
 package.override rec {
-  version = "1.28.0";
+  version = "1.28.2";
   reconstructLock = true;
 
   src = pkgs.fetchFromGitHub {
     owner = "Koenkk";
     repo = "zigbee2mqtt";
     rev = version;
-    sha256 = "0GVU2bjghFdNyXljUGzxO71qhbHMVoO7I4E2c237+mw=";
+    sha256 = "sha256-+oncdhpm+CUeoTfDbpVaPT0WIQx/BLdOptV3pC6XtBE=";
   };
 
   passthru.tests.zigbee2mqtt = nixosTests.zigbee2mqtt;
