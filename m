From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/os-specific/linux/dmidecode/default.nix
Date: Thu, 17 Sep 2020 18:33:30 +0000
Message-ID: <98171.patch.bb33a0cb9280@nixpkgs.nixlore.dev>
In-Reply-To: <98171@nixpkgs.nixlore.dev>
References: <98171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98171/commits/bb33a0cb92804e691180d74d96394b68583dd92c
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Julian Stecklina <js@alien8.de>
---
 pkgs/os-specific/linux/dmidecode/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/dmidecode/default.nix b/pkgs/os-specific/linux/dmidecode/default.nix
index d0c2c06de650..bb751c40e8f2 100644
--- a/pkgs/os-specific/linux/dmidecode/default.nix
+++ b/pkgs/os-specific/linux/dmidecode/default.nix
@@ -4,7 +4,8 @@ stdenv.mkDerivation rec {
   pname = "dmidecode";
   version = "3.2.8";
   src = fetchurl {
-    # Download version in upstream is 3.2. Version 3.2.8 does not come from upstream and was made up to differentiate the applied recommended patches bellow.
+    # Download version in upstream is 3.2. Version 3.2.8 does not come from upstream
+    # and was made up to differentiate the applied recommended patches below.
     url = "mirror://savannah/dmidecode/${pname}-3.2.tar.xz";
     sha256 = "1pcfhcgs2ifdjwp7amnsr3lq95pgxpr150bjhdinvl505px0cw07";
   };
