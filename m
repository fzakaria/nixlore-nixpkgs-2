From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] arcan.arcan: 0.6.1pre1+unstable=2021-07-30 -> 0.6.1pre1+unstable=2021-09-05
Date: Mon, 06 Sep 2021 07:48:17 +0000
Message-ID: <136865.patch.ef4ca107cbc1@nixpkgs.nixlore.dev>
In-Reply-To: <136865@nixpkgs.nixlore.dev>
References: <136865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136865/commits/ef4ca107cbc14883980977f9e62008768953c279
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/arcan/arcan.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/arcan/arcan.nix b/pkgs/desktops/arcan/arcan.nix
index 6cd31001fa76..a0d037725ed0 100644
--- a/pkgs/desktops/arcan/arcan.nix
+++ b/pkgs/desktops/arcan/arcan.nix
@@ -52,13 +52,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "arcan";
-  version = "0.6.1pre1+unstable=2021-07-30";
+  version = "0.6.1pre1+unstable=2021-09-05";
 
   src = fetchFromGitHub {
     owner = "letoram";
     repo = "arcan";
-    rev = "885b2f0c9e031fd157af21302af2027ecbe3fe1f";
-    hash = "sha256-tj5kPa5OWCGt7LTzo4ZYV1UjBpOrjQHER/K+ZfL3h+8=";
+    rev = "525521177e4458199d7a57f8e6d37d41c04a988d";
+    hash = "sha256-RsvTHPIvF9TeOfjPGcArptIiF9g42BfZkVMCbjJcXnE=";
   };
 
   postUnpack = ''
