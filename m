From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cataclysm-dda: 0.E -> 0.E-2
Date: Fri, 17 Jul 2020 15:27:57 +0000
Message-ID: <93349.patch.cde87e727f89@nixpkgs.nixlore.dev>
In-Reply-To: <93349@nixpkgs.nixlore.dev>
References: <93349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93349/commits/cde87e727f89534773b7f0b32634bfe708e042d5
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
index ad1a9c409d57..c046b0d3a2d8 100644
--- a/pkgs/games/cataclysm-dda/default.nix
+++ b/pkgs/games/cataclysm-dda/default.nix
@@ -9,12 +9,12 @@ let
 in
 
 stdenv.mkDerivation (common // rec {
-  version = "0.E";
+  version = "0.E-2";
   name = "cataclysm-dda-${version}";
 
   src = fetchFromCleverRaven {
     rev = version;
-    sha256 = "0pbi0fw37zimzdklfj58s1ql0wlqq7dy6idkcsib3hn910ajaxan";
+    sha256 = "15l6w6lxays7qmsv0ci2ry53asb9an9dh7l7fc13256k085qcg68";
   };
 
   patches = [ ./patches/fix_locale_dir.patch ];
