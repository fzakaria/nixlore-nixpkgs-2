From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] pantheon.switchboard-plug-wacom: 8.0.2 -> 9.0.0
Date: Sun, 13 Dec 2026 09:23:55 +0000
Message-ID: <601757.patch.14151c5305d4@nixpkgs.nixlore.dev>
In-Reply-To: <601757@nixpkgs.nixlore.dev>
References: <601757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601757/commits/14151c5305d43429d79198df49572bda395e5e92
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/settings-wacom/compare/8.0.2...9.0.0
---
 .../pantheon/apps/switchboard-plugs/wacom/default.nix     | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/wacom/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/wacom/default.nix
index de47b29b1760..dcdb1831041f 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/wacom/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/wacom/default.nix
@@ -16,19 +16,17 @@
   libgudev,
   libwacom,
   switchboard,
-  libxi,
-  libx11,
 }:
 
 stdenv.mkDerivation rec {
   pname = "switchboard-plug-wacom";
-  version = "8.0.2";
+  version = "9.0.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "settings-wacom";
     tag = version;
-    hash = "sha256-LA3sOY5ENaSO99AMLAqPryEfyPsKwcatzZoGOhbvCJY=";
+    hash = "sha256-6qax5TPXoC6SZBNw6Q3a1NjnnTpmJjDic/DzjtBQPz4=";
   };
 
   nativeBuildInputs = [
@@ -48,8 +46,6 @@ stdenv.mkDerivation rec {
     libgudev
     libwacom
     switchboard
-    libx11
-    libxi
   ];
 
   passthru = {
