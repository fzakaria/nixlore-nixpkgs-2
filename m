From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gsoap: 2.8.108 -> 2.8.122
Date: Tue, 28 Jun 2022 10:48:14 +0000
Message-ID: <179438.patch.886c9418e66e@nixpkgs.nixlore.dev>
In-Reply-To: <179438@nixpkgs.nixlore.dev>
References: <179438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179438/commits/886c9418e66e86529ee7823cbd4c67c378b800bc
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gsoap/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gsoap/default.nix b/pkgs/development/libraries/gsoap/default.nix
index 08b8146ac0a8..2d357d6ec3df 100644
--- a/pkgs/development/libraries/gsoap/default.nix
+++ b/pkgs/development/libraries/gsoap/default.nix
@@ -5,11 +5,11 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "gsoap";
-  version = "${majorVersion}.108";
+  version = "${majorVersion}.122";
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/gsoap2/gsoap-${majorVersion}/gsoap_${version}.zip";
-    sha256 = "0x58bwlclk7frv03kg8bp0pm7zl784samvbzskrnr7dl5v866nvl";
+    url = "mirror://sourceforge/project/gsoap2/gsoap_${version}.zip";
+    sha256 = "sha256-PrhIbJhrRAcbtfGe97mQeR+Bm7JnwL9kDpW9mRBw+tg=";
   };
 
   buildInputs = [ openssl zlib ];
