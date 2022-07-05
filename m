From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdwarf: mark known vulnerable
Date: Tue, 05 Jul 2022 23:01:40 +0000
Message-ID: <180291.patch.6bc866f5bda5@nixpkgs.nixlore.dev>
In-Reply-To: <180291@nixpkgs.nixlore.dev>
References: <180291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180291/commits/6bc866f5bda5bafffada5e0790942bb4e6831e3e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: #177227
---
 pkgs/development/libraries/libdwarf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libdwarf/default.nix b/pkgs/development/libraries/libdwarf/default.nix
index 0d512b04201a..71e6f9796450 100644
--- a/pkgs/development/libraries/libdwarf/default.nix
+++ b/pkgs/development/libraries/libdwarf/default.nix
@@ -13,6 +13,7 @@ let
     homepage = "https://www.prevanders.net/dwarf.html";
     platforms = lib.platforms.linux;
     license = lib.licenses.lgpl21Plus;
+    knownVulnerabilities = [ "CVE-2022-32200" ];
   };
 
 in rec {
