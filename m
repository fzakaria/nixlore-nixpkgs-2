From: "Beryshadow" <beryshadow@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inav-configurator: 5.1.0 -> 6.1.0
Date: Sun, 11 Jun 2023 17:44:11 +0000
Message-ID: <237223.patch.4569b05ddc78@nixpkgs.nixlore.dev>
In-Reply-To: <237223@nixpkgs.nixlore.dev>
References: <237223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237223/commits/4569b05ddc788b333bf6d079a722005052de2d02
X-GitHub-Login: Beryshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/robotics/inav-configurator/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/robotics/inav-configurator/default.nix b/pkgs/applications/science/robotics/inav-configurator/default.nix
index 9efb9163e5e0..dff0fd5cd2fa 100644
--- a/pkgs/applications/science/robotics/inav-configurator/default.nix
+++ b/pkgs/applications/science/robotics/inav-configurator/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "inav-configurator";
-  version = "5.1.0";
+  version = "6.1.0";
 
   src = fetchurl {
     url = "https://github.com/iNavFlight/inav-configurator/releases/download/${version}/INAV-Configurator_linux64_${version}.tar.gz";
-    sha256 = "sha256-ZvZxQICa5fnJBTx0aW/hqQCuhQW9MkcVa2sOjPYaPXM=";
+    sha256 = "sha256-HIicfkPM824+T+zNWK9l6VDZd9Yt/1fVTQjYqfqoUSs=";
   };
 
   icon = fetchurl {
