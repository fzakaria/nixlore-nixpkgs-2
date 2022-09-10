From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libime: 2022-07-11 -> 1.0.14
Date: Sat, 10 Sep 2022 01:50:50 +0000
Message-ID: <190600.patch.d7f7edc29cc3@nixpkgs.nixlore.dev>
In-Reply-To: <190600@nixpkgs.nixlore.dev>
References: <190600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190600/commits/d7f7edc29cc33e5bd83ccf674cfdd0e26e1c1ca2
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libime/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/libime/default.nix b/pkgs/development/libraries/libime/default.nix
index 85d5c30691c1..d1f14664344d 100644
--- a/pkgs/development/libraries/libime/default.nix
+++ b/pkgs/development/libraries/libime/default.nix
@@ -13,26 +13,26 @@ let
     url = "https://download.fcitx-im.org/data/table.tar.gz";
     sha256 = "1dw7mgbaidv3vqy0sh8dbfv8631d2zwv5mlb7npf69a1f8y0b5k1";
   };
-  arpaVer = "20220630";
+  arpaVer = "20220810";
   arpa = fetchurl {
     url = "https://download.fcitx-im.org/data/lm_sc.arpa-${arpaVer}.tar.xz";
-    sha256 = "sha256-jTsPqPoWuT0NRZDwLaBAKcJxNktZJcHJAoRcN0oqAL8=";
+    sha256 = "sha256-oRvJfSda2vGV+brIVDaK4GzbSg/h7s9Z21rlgGFdtPo=";
   };
-  dictVer = "20220706";
+  dictVer = "20220810";
   dict = fetchurl {
     url = "https://download.fcitx-im.org/data/dict-${dictVer}.tar.xz";
-    sha256 = "sha256-vNeR//eDr7QMHI6S2z+Dc0+Lk8nGriwV4eqHeLkHB3k=";
+    sha256 = "sha256-lxdS9BMYgAfo0ZFYwRuFyVXiXXsyHsInXEs69tioXSY=";
   };
 in
 stdenv.mkDerivation rec {
   pname = "libime";
-  version = "unstable-2022-07-11";
+  version = "1.0.14";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = "libime";
-    rev = "1adb14eb0617ef0eb0f07ad99684f43ca8a4395c";
-    sha256 = "sha256-UldswsnkMuJh2G/EdsFl4CS7Y2RSRAb1hYeWUA2MHPw=";
+    rev = version;
+    sha256 = "sha256-O89Op2dxuhGgCxuy2GLI0waCgDreJKNQ5tTvsx/0/fk=";
     fetchSubmodules = true;
   };
 
