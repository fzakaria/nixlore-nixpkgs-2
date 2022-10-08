From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdwarf: mark vulnerable to CVE-2022-39170
Date: Sat, 08 Oct 2022 07:41:16 +0000
Message-ID: <195050.patch.1008f95809c8@nixpkgs.nixlore.dev>
In-Reply-To: <195050@nixpkgs.nixlore.dev>
References: <195050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195050/commits/1008f95809c892d5d4ecb83f0cce51c7afd57aee
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libdwarf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libdwarf/default.nix b/pkgs/development/libraries/libdwarf/default.nix
index 71e6f9796450..b6c463cebded 100644
--- a/pkgs/development/libraries/libdwarf/default.nix
+++ b/pkgs/development/libraries/libdwarf/default.nix
@@ -13,7 +13,7 @@ let
     homepage = "https://www.prevanders.net/dwarf.html";
     platforms = lib.platforms.linux;
     license = lib.licenses.lgpl21Plus;
-    knownVulnerabilities = [ "CVE-2022-32200" ];
+    knownVulnerabilities = [ "CVE-2022-32200" "CVE-2022-39170" ];
   };
 
 in rec {
