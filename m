From: "Henrique A. Schmaiske" <ishenriquealbert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add sha256
Date: Thu, 23 Mar 2023 16:40:34 +0000
Message-ID: <222761.patch.d57dca635f93@nixpkgs.nixlore.dev>
In-Reply-To: <222761@nixpkgs.nixlore.dev>
References: <222761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222761/commits/d57dca635f93e36b9e9315bf3af9d58f5967d897
X-GitHub-Login: henriquealbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/meteor/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/meteor/default.nix b/pkgs/servers/meteor/default.nix
index 1bb041f521d3..2f070cd912e4 100644
--- a/pkgs/servers/meteor/default.nix
+++ b/pkgs/servers/meteor/default.nix
@@ -8,15 +8,15 @@ let
   srcs = {
     x86_64-linux = fetchurl {
       url = "https://static.meteor.com/packages-bootstrap/${version}/meteor-bootstrap-os.linux.x86_64.tar.gz";
-      sha256 = "";
+      sha256 = "17cc50b1775af77af1947e7e4f988a750edb8db5f55768a19afc6f4e7c9c0a09";
     };
     x86_64-darwin = fetchurl {
       url = "https://static.meteor.com/packages-bootstrap/${version}/meteor-bootstrap-os.osx.x86_64.tar.gz";
-      sha256 = "";
+      sha256 = "72c642f13ff468d84471ab14ddde690c8bb131db906fd963380d5d95adbfe09d";
     };
     aarch64-darwin = fetchurl {
       url = "https://static.meteor.com/packages-bootstrap/${version}/meteor-bootstrap-os.osx.arm64.tar.gz";
-      sha256 = "";
+      sha256 = "ebea0a122a2ae4ca36df1bd530991bc25abeb6d011583f1850cf4ab756ed912b";
     };
   };
 in
