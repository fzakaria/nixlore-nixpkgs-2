From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zigbee2mqtt: 1.28.0 -> 1.28.4
Date: Sat, 03 Dec 2022 21:34:35 +0000
Message-ID: <204358.patch.a32fe8ff31d2@nixpkgs.nixlore.dev>
In-Reply-To: <204358@nixpkgs.nixlore.dev>
References: <204358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204358/commits/a32fe8ff31d2fde3e62f21c6217c13dcec5b8657
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Koenkk/zigbee2mqtt/releases/tag/1.28.4
https://github.com/Koenkk/zigbee2mqtt/releases/tag/1.28.3
https://github.com/Koenkk/zigbee2mqtt/releases/tag/1.28.2
https://github.com/Koenkk/zigbee2mqtt/releases/tag/1.28.1
(cherry picked from commit 05fd51130c84b0a07b57dbf5e20082dd89655943)
---
 pkgs/servers/zigbee2mqtt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/zigbee2mqtt/default.nix b/pkgs/servers/zigbee2mqtt/default.nix
index bd8f2783cefa..a5224f9e615e 100644
--- a/pkgs/servers/zigbee2mqtt/default.nix
+++ b/pkgs/servers/zigbee2mqtt/default.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "zigbee2mqtt";
-  version = "1.28.0";
+  version = "1.28.4";
 
   src = fetchFromGitHub {
     owner = "Koenkk";
     repo = "zigbee2mqtt";
     rev = version;
-    hash = "sha256-0GVU2bjghFdNyXljUGzxO71qhbHMVoO7I4E2c237+mw=";
+    hash = "sha256-7eyCmgpbcjPrpFHscHTab6xRnL4ABvaYaaVcbUcynT8=";
   };
 
-  npmDepsHash = "sha256-LcPJtvtnBcPRVrdBWeHr7yznh26NwQpJxJZidX5rHVQ=";
+  npmDepsHash = "sha256-qQPn2BwXwXyzyPYYRmgIvzJENZ/XKWATcludorlFEZw=";
 
   nativeBuildInputs = [
     python3
