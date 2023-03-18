From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: unstable-2023-02-20 -> unstable-2023-03-15
Date: Sat, 18 Mar 2023 22:14:46 +0000
Message-ID: <221905.patch.9203d2c69b7f@nixpkgs.nixlore.dev>
In-Reply-To: <221905@nixpkgs.nixlore.dev>
References: <221905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221905/commits/9203d2c69b7f1351d9d763994e434535c0142ed5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index 3be8eb51a7ef..8cfd5413dd4c 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "unstable-2023-02-20";
+  version = "unstable-2023-03-15";
 
   src = fetchFromGitHub {
     owner = "KevinOConnor";
     repo = "klipper";
-    rev = "848a78d1a548cfe28af20d5d0ab021558368cfae";
-    sha256 = "sha256-pSuGNBvLBJ64pm4hECign2FhtAPx6xnXlhCa2eFzrwE=";
+    rev = "c54d83c9f134d47f00da5ecd0d762e01748aaa59";
+    sha256 = "sha256-zPK1dzUFLQmno4A7jEStininVcYpUh0WAFjlAqnTLS0=";
   };
 
   sourceRoot = "source/klippy";
