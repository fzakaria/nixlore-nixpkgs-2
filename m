From: "PHPoenX" <44681863+PHPoenX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radare2-cutter: remove
Date: Fri, 08 Apr 2022 14:18:57 +0000
Message-ID: <167882.patch.cd650998f7eb@nixpkgs.nixlore.dev>
In-Reply-To: <167882@nixpkgs.nixlore.dev>
References: <167882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167882/commits/cd650998f7eb2c399ead2e5290acc4ad79016f28
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cutter for radare2 became iaito, which is unpackaged for nix
---
 pkgs/top-level/aliases.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f3a3ed3404d1..66202db75fd5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1027,7 +1027,7 @@ mapAliases ({
 
   ### R ###
 
-  radare2-cutter = cutter; # Added 2021-03-30
+  radare2-cutter = throw "cutter has been moved to rizin as backend, use 'cutter' or build 'iaito' from sources by yourself";
   raspberrypi-tools = throw "raspberrypi-tools has been removed in favor of identical 'libraspberrypi'"; # Added 2020-12-24
   rawdog = throw "rawdog has been removed from nixpkgs as it still requires python2"; # Added 2022-01-01
   rdiff_backup = throw "'rdiff_backup' has been renamed to/replaced by 'rdiff-backup'"; # Converted to throw 2022-02-22
