From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] unifi: Disable unsupported options in NixOS tests
Date: Mon, 27 Dec 2021 12:12:20 +0000
Message-ID: <152338.patch.dd8838a474e3@nixpkgs.nixlore.dev>
In-Reply-To: <152338@nixpkgs.nixlore.dev>
References: <152338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152338/commits/dd8838a474e35a88c323b4e536ba318632d4c1d8
X-GitHub-Login: PeterHindes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/unifi.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/unifi.nix b/nixos/tests/unifi.nix
index 34284811abfb..dde7e21a199a 100644
--- a/nixos/tests/unifi.nix
+++ b/nixos/tests/unifi.nix
@@ -19,7 +19,6 @@ let
       services.unifi = {
         enable = true;
         unifiPackage = unifi;
-        openFirewall = false;
       };
     };
 
