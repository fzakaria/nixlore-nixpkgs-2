From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] sudo: 1.9.12p2 -> 1.9.13
Date: Tue, 28 Feb 2023 14:13:12 +0000
Message-ID: <218809.patch.532f3aa60524@nixpkgs.nixlore.dev>
In-Reply-To: <218809@nixpkgs.nixlore.dev>
References: <218809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218809/commits/532f3aa6052404b1dedcdc9e6986533d7b209a99
X-GitHub-Login: Sebastiaan-Alvarez-Rodriguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 22fc044afc41a5eb16bbfb3ccf59bd6a82b3d383)
---
 pkgs/tools/security/sudo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/sudo/default.nix b/pkgs/tools/security/sudo/default.nix
index d3885acee018..0acc6e6a971e 100644
--- a/pkgs/tools/security/sudo/default.nix
+++ b/pkgs/tools/security/sudo/default.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "sudo";
-  version = "1.9.12p2";
+  version = "1.9.13";
 
   src = fetchurl {
     url = "https://www.sudo.ws/dist/${pname}-${version}.tar.gz";
-    hash = "sha256-uaCxrg8d3Zvn8+r+cL4F7oH1cvb1NmMsRM1BAbsqhTk=";
+    hash = "sha256-P1VFW0btsKEp2SXcw5ly8S98f7eNDMq2AX7hbIF35DY=";
   };
 
   prePatch = ''
