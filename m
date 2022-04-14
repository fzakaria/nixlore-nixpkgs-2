From: "Maxine Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _1password-gui: 8.6.0 -> 8.6.1
Date: Thu, 14 Apr 2022 11:51:00 +0000
Message-ID: <168626.patch.3889ddc2fee7@nixpkgs.nixlore.dev>
In-Reply-To: <168626@nixpkgs.nixlore.dev>
References: <168626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168626/commits/3889ddc2fee770d76e3ac6100165e2c49fdc6387
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/1password-gui/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
index 311ef3037bb8..266cecf28916 100644
--- a/pkgs/applications/misc/1password-gui/default.nix
+++ b/pkgs/applications/misc/1password-gui/default.nix
@@ -42,11 +42,11 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "1password";
-  version = "8.6.0";
+  version = "8.6.1";
 
   src = fetchurl {
     url = "https://downloads.1password.com/linux/tar/stable/x86_64/1password-${version}.x64.tar.gz";
-    sha256 = "AgmLbf2YHZr8McSIL5dxp5HxOC7gLrZWIopuA7aL0JI=";
+    sha256 = "sha256-CbSx1UJAvNrA1gTQyi6r8NgjwQ7H+tqWU9t3TUNrDMg=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -128,7 +128,7 @@ in stdenv.mkDerivation rec {
     description = "Multi-platform password manager";
     homepage = "https://1password.com/";
     license = licenses.unfree;
-    maintainers = with maintainers; [ timstott savannidgerinel ];
+    maintainers = with maintainers; [ timstott savannidgerinel maxeaubrey ];
     platforms = [ "x86_64-linux" ];
   };
 }
