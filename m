From: "Luis De Siqueira" <luis@pleme.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] remove trailing whitespaces
Date: Tue, 17 Jan 2023 21:19:49 +0000
Message-ID: <211287.patch.1fd344a46810@nixpkgs.nixlore.dev>
In-Reply-To: <211287@nixpkgs.nixlore.dev>
References: <211287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211287/commits/1fd344a46810297a0631c7e5bd4ad2287ea37366
X-GitHub-Login: drzln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/consul.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
index d2eb6a9ec518..4d5b1448fd02 100644
--- a/nixos/modules/services/networking/consul.nix
+++ b/nixos/modules/services/networking/consul.nix
@@ -20,9 +20,9 @@ let
   systemdDevices = forEach devices
     (i: "sys-subsystem-net-devices-${utils.escapeSystemdPath i}.device");
 
-  consulCmdStr = if cfg.devMode then 
-    "@${cfg.package}/bin/consul consul agent -dev" 
-    else 
+  consulCmdStr = if cfg.devMode then
+    "@${cfg.package}/bin/consul consul agent -dev"
+    else
     "@${cfg.package}/bin/consul consul agent -config-dir /etc/consul.d"
       + concatMapStrings (n: " -config-file ${n}") configFiles;
 in
