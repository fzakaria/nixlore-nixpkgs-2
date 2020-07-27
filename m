From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] fontconfig: bump configVersion to 2.13
Date: Mon, 27 Jul 2020 01:44:47 +0000
Message-ID: <93943.patch.87786bc47f70@nixpkgs.nixlore.dev>
In-Reply-To: <93943@nixpkgs.nixlore.dev>
References: <93943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93943/commits/87786bc47f70646fefcbb1dbafd7d7326b97fc7b
X-GitHub-Login: piq9117
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fontconfig/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index 37f88a770fc6..b1bcf74fed46 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -23,7 +23,7 @@
 */
 
 let
-  configVersion = "2.11"; # bump whenever fontconfig breaks compatibility with older configurations
+  configVersion = "2.13"; # bump whenever fontconfig breaks compatibility with older configurations
 in
 stdenv.mkDerivation rec {
   pname = "fontconfig";
