From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden: 2022.5.1 -> 2022.6.0
Date: Thu, 07 Jul 2022 06:51:04 +0000
Message-ID: <180439.patch.944212e53c21@nixpkgs.nixlore.dev>
In-Reply-To: <180439@nixpkgs.nixlore.dev>
References: <180439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180439/commits/944212e53c213b1b12a57877641ed2e26f983222
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/bitwarden/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
index 9ae5da86497b..84c35b0e1aee 100644
--- a/pkgs/tools/security/bitwarden/default.nix
+++ b/pkgs/tools/security/bitwarden/default.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bitwarden";
-  version = "2022.5.1";
+  version = "2022.6.0";
 
   src = fetchurl {
     url = "https://github.com/bitwarden/clients/releases/download/desktop-v${version}/Bitwarden-${version}-amd64.deb";
-    sha256 = "sha256-L6Mow4wC5PlpR9IYXOztW4FyGDq9wWEuV2PvzQ7M/rU=";
+    sha256 = "sha256-AmKi+iLQiSlmJcCn5AgJMGwwJ2L4VyhoP0xeuUTukzw=";
   };
 
   desktopItem = makeDesktopItem {
