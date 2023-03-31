From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: unstable-2023-03-15 -> unstable-2023-03-30
Date: Fri, 31 Mar 2023 11:16:27 +0000
Message-ID: <224059.patch.72306f13681b@nixpkgs.nixlore.dev>
In-Reply-To: <224059@nixpkgs.nixlore.dev>
References: <224059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224059/commits/72306f13681bfe801f5b2cdfe2cd52a8ff36fdef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index 8cfd5413dd4c..eb1973dafc16 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "unstable-2023-03-15";
+  version = "unstable-2023-03-30";
 
   src = fetchFromGitHub {
     owner = "KevinOConnor";
     repo = "klipper";
-    rev = "c54d83c9f134d47f00da5ecd0d762e01748aaa59";
-    sha256 = "sha256-zPK1dzUFLQmno4A7jEStininVcYpUh0WAFjlAqnTLS0=";
+    rev = "fec7ddd8aefd9561fffd7f1ccecd7231002dc884";
+    sha256 = "sha256-Kwmsy0hKOOT6sbmmYx/LVOM+mO06jZv2zxwy1ClZuy4=";
   };
 
   sourceRoot = "source/klippy";
