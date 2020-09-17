From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dmidecode: fixes blank space
Date: Thu, 17 Sep 2020 18:33:29 +0000
Message-ID: <98171.patch.ce07b00af16b@nixpkgs.nixlore.dev>
In-Reply-To: <98171@nixpkgs.nixlore.dev>
References: <98171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98171/commits/ce07b00af16b2c8d7dce3c1db80bfcbb13fc8bb6
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dmidecode/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/dmidecode/default.nix b/pkgs/os-specific/linux/dmidecode/default.nix
index fd0a50962835..d0c2c06de650 100644
--- a/pkgs/os-specific/linux/dmidecode/default.nix
+++ b/pkgs/os-specific/linux/dmidecode/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     url = "mirror://savannah/dmidecode/${pname}-3.2.tar.xz";
     sha256 = "1pcfhcgs2ifdjwp7amnsr3lq95pgxpr150bjhdinvl505px0cw07";
   };
-  
+
   patches = [
     # suggested patches for 3.2 according to https://www.nongnu.org/dmidecode/
     (fetchpatch {
