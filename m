From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_latest.prl-tools: 18.3.0-53606 -> 18.3.1-53614
Date: Fri, 09 Jun 2023 09:48:40 +0000
Message-ID: <236818.patch.ee002b53e516@nixpkgs.nixlore.dev>
In-Reply-To: <236818@nixpkgs.nixlore.dev>
References: <236818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236818/commits/ee002b53e5161c439a91d492e28bcafdf39696f0
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/prl-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
index 933622b68144..561925b870d0 100644
--- a/pkgs/os-specific/linux/prl-tools/default.nix
+++ b/pkgs/os-specific/linux/prl-tools/default.nix
@@ -35,14 +35,14 @@ let
   ];
 in
 stdenv.mkDerivation rec {
-  version = "18.3.0-53606";
+  version = "18.3.1-53614";
   pname = "prl-tools";
 
   # We download the full distribution to extract prl-tools-lin.iso from
   # => ${dmg}/Parallels\ Desktop.app/Contents/Resources/Tools/prl-tools-lin.iso
   src = fetchurl {
     url = "https://download.parallels.com/desktop/v${lib.versions.major version}/${version}/ParallelsDesktop-${version}.dmg";
-    hash = "sha256-uthaY6266YJqh5UtlI6ifmJVZVC6JTlsEoxEUOihx4I=";
+    hash = "sha256-MZtNxByY2GSoPFeH9mPieCPPNfUgfla+lYgpeD+SgOc=";
   };
 
   hardeningDisable = [ "pic" "format" ];
