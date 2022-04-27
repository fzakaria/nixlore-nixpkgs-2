From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: unstable-2022-03-14 -> unstable-2022-04-26
Date: Wed, 27 Apr 2022 06:30:51 +0000
Message-ID: <170575.patch.775a937227e8@nixpkgs.nixlore.dev>
In-Reply-To: <170575@nixpkgs.nixlore.dev>
References: <170575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170575/commits/775a937227e83bbded387d98c03f8e753f04ddd1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index b882bc589c61..c7ea5bdb2ba8 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "unstable-2022-03-14";
+  version = "unstable-2022-04-26";
 
   src = fetchFromGitHub {
     owner = "KevinOConnor";
     repo = "klipper";
-    rev = "30098db22a43274ceb87e078e603889f403a35c4";
-    sha256 = "sha256-ORpXBFGPY6A/HEYX9Hhwb3wP2KcAE+z3pTxf6j7CwGg=";
+    rev = "d9daeb0803df2478c3055fd495bdfac58dc69c7b";
+    sha256 = "sha256-cL/GtSvipROnJ7JzgsObY7m1wX5rBscNnI/w/f1s+aQ=";
   };
 
   sourceRoot = "source/klippy";
