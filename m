From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mycrypto: 1.7.11 -> 1.7.12
Date: Sat, 15 Aug 2020 20:57:04 +0000
Message-ID: <95534.patch.2d05f181e75e@nixpkgs.nixlore.dev>
In-Reply-To: <95534@nixpkgs.nixlore.dev>
References: <95534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95534/commits/2d05f181e75eca57eeaee876e699c72b64249ea1
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/mycrypto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/mycrypto/default.nix b/pkgs/applications/blockchains/mycrypto/default.nix
index 094d65fc7f9e..77e603e8380b 100644
--- a/pkgs/applications/blockchains/mycrypto/default.nix
+++ b/pkgs/applications/blockchains/mycrypto/default.nix
@@ -4,8 +4,8 @@
 
 let
   pname = "MyCrypto";
-  version = "1.7.11";
-  sha256 = "0k9vpmy6q5vkypicfsw87qg8s4xrs5gmzvdabhxpn0i5yikl8qy0";
+  version = "1.7.12";
+  sha256 = "0zmdmkli9zxygrcvrd4lbi0xqyq32dqlkxby8lsjknj1nd6l26n3";
   name = "${pname}-${version}";
 
   src = fetchurl {
