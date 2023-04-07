From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: unstable-2023-03-30 -> unstable-2023-04-07
Date: Fri, 07 Apr 2023 19:58:33 +0000
Message-ID: <225210.patch.69b3fd16d3dc@nixpkgs.nixlore.dev>
In-Reply-To: <225210@nixpkgs.nixlore.dev>
References: <225210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225210/commits/69b3fd16d3dc3b9388650d7b02b69d76f3ec3cbe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index eb1973dafc16..8450624aef63 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "unstable-2023-03-30";
+  version = "unstable-2023-04-07";
 
   src = fetchFromGitHub {
     owner = "KevinOConnor";
     repo = "klipper";
-    rev = "fec7ddd8aefd9561fffd7f1ccecd7231002dc884";
-    sha256 = "sha256-Kwmsy0hKOOT6sbmmYx/LVOM+mO06jZv2zxwy1ClZuy4=";
+    rev = "83308a10510ca4efa022c463b5e6455192f8a0a7";
+    sha256 = "sha256-d0xLQFoWfe/cPs4Jk8Y44UTn1Y0sPtSDUUB+Lw3pobQ=";
   };
 
   sourceRoot = "source/klippy";
