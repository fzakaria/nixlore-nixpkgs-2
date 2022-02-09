From: "nixpkgs-upkeep-bot" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscodium: 1.64.0 -> 1.64.1
Date: Wed, 09 Feb 2022 12:10:43 +0000
Message-ID: <158776.patch.ac3859e07db4@nixpkgs.nixlore.dev>
In-Reply-To: <158776@nixpkgs.nixlore.dev>
References: <158776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158776/commits/ac3859e07db43fa851e454e1684351ce48034aae
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscodium.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index d5d52010e050..fecc9ba1b420 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -13,10 +13,10 @@ let
   archive_fmt = if system == "x86_64-darwin" then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "0s45ydca4lmcyki58n4zmvdpn32x7z1q249i3qxcn2a5ay2mhhxc";
-    x86_64-darwin = "1wab60dx5hfgmsw313qk8cbwvyq291d1q82hwll129dgcfhkrzrj";
-    aarch64-linux = "1mkvca3hjcqf3k0v04lynmlm5j3lj86l5j15a505a3f8xp97yvdy";
-    armv7l-linux = "1lcaq5k17km9p6xx26dpxgq5zrnjvh3yf8svz5nb5fa01v8fz4ds";
+    x86_64-linux = "1rn51gfw39y3hfd10l5z88yb2a6sw468ni1s58fs8dy3w56fkz85";
+    x86_64-darwin = "1p1dyhv66pqyl7502m0g4ds7kih18vzlxkc4ihm0iwl433jmazwc";
+    aarch64-linux = "0b1n9i3yqvml9xx452rpp039zi0bybsw10y8gjl8lmiqmjswg5y8";
+    armv7l-linux = "01cj58ijfidhmxa19jr7vjbz5j2d1adwijqm75fx5gh3xj6jx1k5";
   }.${system};
 
   sourceRoot = {
@@ -31,7 +31,7 @@ in
 
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.64.0";
+    version = "1.64.1";
     pname = "vscodium";
 
     executableName = "codium";
