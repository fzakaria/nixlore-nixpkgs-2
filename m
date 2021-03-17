From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.googlemaps: 4.4.2 -> 4.4.5
Date: Wed, 17 Mar 2021 00:59:14 +0000
Message-ID: <116573.patch.644da1a2c89d@nixpkgs.nixlore.dev>
In-Reply-To: <116573@nixpkgs.nixlore.dev>
References: <116573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116573/commits/644da1a2c89d2321a5eb482e1f17f369516a2d74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/googlemaps/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/googlemaps/default.nix b/pkgs/development/python-modules/googlemaps/default.nix
index 007d4eb2cea7..dc5045164ce1 100644
--- a/pkgs/development/python-modules/googlemaps/default.nix
+++ b/pkgs/development/python-modules/googlemaps/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "googlemaps";
-  version = "4.4.2";
+  version = "4.4.5";
   disabled = isPy27;
 
   src = fetchFromGitHub {
     owner = "googlemaps";
     repo = "google-maps-services-python";
     rev = "v${version}";
-    sha256 = "DYhW1OGce/0gY7Jmwq6iM45PxLyXIYo4Cfg2u6Xuyg4=";
+    sha256 = "0038c0hcd96hrv12kg7f4r4wviyg0cfwwr7af3mcck1aqpvykms5";
   };
 
   propagatedBuildInputs = [ requests ];
