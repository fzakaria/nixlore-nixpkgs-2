From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden: 2022.6.2 -> 2022.8.0
Date: Mon, 08 Aug 2022 14:31:33 +0000
Message-ID: <185670.patch.55728207ba77@nixpkgs.nixlore.dev>
In-Reply-To: <185670@nixpkgs.nixlore.dev>
References: <185670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185670/commits/55728207ba7781e4c9570045a54b30e9585f3f66
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bitwarden/clients/releases/tag/desktop-v2022.8.0
---
 pkgs/tools/security/bitwarden/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
index e440ef4eedb8..ce65c2d8bbd5 100644
--- a/pkgs/tools/security/bitwarden/default.nix
+++ b/pkgs/tools/security/bitwarden/default.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bitwarden";
-  version = "2022.6.2";
+  version = "2022.8.0";
 
   src = fetchurl {
     url = "https://github.com/bitwarden/clients/releases/download/desktop-v${version}/Bitwarden-${version}-amd64.deb";
-    sha256 = "sha256-FaYxnCUsKBMbPhiNKcB4eZFDN0fC1nfG6Si4UK6ekh0=";
+    sha256 = "sha256-3JYy4rmxfE768kiBcPwgg1B7YgkHuUV7qBy3llXkkvM=";
   };
 
   desktopItem = makeDesktopItem {
