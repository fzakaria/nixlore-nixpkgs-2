From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/40] qca2: 2.2.1 -> 2.3.1
Date: Sat, 26 Dec 2020 21:04:32 +0000
Message-ID: <107666.patch.29d6068ad032@nixpkgs.nixlore.dev>
In-Reply-To: <107666@nixpkgs.nixlore.dev>
References: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666/commits/29d6068ad0328dbe133e0d9ce3f46745bbe2c600
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qca2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qca2/default.nix b/pkgs/development/libraries/qca2/default.nix
index bb89d6926815..af85d9f1f3cd 100644
--- a/pkgs/development/libraries/qca2/default.nix
+++ b/pkgs/development/libraries/qca2/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "qca";
-  version = "2.2.1";
+  version = "2.3.1";
 
   src = fetchurl {
     url = "http://download.kde.org/stable/qca/${version}/qca-${version}.tar.xz";
-    sha256 = "00kv1vsrc8fp556hm8s6yw3240vx3l4067q6vfxrb3gdwgcd45np";
+    sha256 = "c13851109abefc4623370989fae3a745bf6b1acb3c2a13a8958539823e974e4b";
   };
 
   nativeBuildInputs = [ cmake pkgconfig ];
