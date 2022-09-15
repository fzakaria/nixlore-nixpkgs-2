From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: unstable-2022-09-11 -> unstable-2022-09-16
Date: Thu, 15 Sep 2022 13:27:34 +0000
Message-ID: <191330.patch.e32e337bcbd5@nixpkgs.nixlore.dev>
In-Reply-To: <191330@nixpkgs.nixlore.dev>
References: <191330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191330/commits/e32e337bcbd5b373963cb0c9c61bc5e752f4f8e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index cc2f635e6201..3a27dd7fac92 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "unstable-2022-09-11";
+  version = "unstable-2022-09-16";
 
   src = fetchFromGitHub {
     owner = "KevinOConnor";
     repo = "klipper";
-    rev = "ee5bdbadd1d00cf161e0b2cdfbcf5c622abc8326";
-    sha256 = "sha256-nVnJQEi6xNMNpC5byG1ce3M5hpJOd53g1ugjHXKY2zI=";
+    rev = "7527e57e5a778d069aaa05b01e03869c63a1a712";
+    sha256 = "sha256-k3tvV7uCdmPN4SvZixvPmOqt5jTN9tz0W6SUXN5g3Ss=";
   };
 
   sourceRoot = "source/klippy";
