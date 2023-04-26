From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/43] keycloak: 20.0.3 -> 20.0.5
Date: Wed, 26 Apr 2023 21:06:01 +0000
Message-ID: <228399.patch.683fd6d8f49d@nixpkgs.nixlore.dev>
In-Reply-To: <228399@nixpkgs.nixlore.dev>
References: <228399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228399/commits/683fd6d8f49df15a831677cbd43d0374b8943aee
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2022-1274

Changelog:
https://www.keycloak.org/2023/02/keycloak-2005-released.html
(cherry picked from commit cc264d492ba4d61be7981ed4ea0d031e4a3eff8f)
---
 pkgs/servers/keycloak/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/keycloak/default.nix b/pkgs/servers/keycloak/default.nix
index bb0c14746891..0f956cf8d78b 100644
--- a/pkgs/servers/keycloak/default.nix
+++ b/pkgs/servers/keycloak/default.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "keycloak";
-  version = "20.0.3";
+  version = "20.0.5";
 
   src = fetchzip {
     url = "https://github.com/keycloak/keycloak/releases/download/${version}/keycloak-${version}.zip";
-    sha256 = "sha256-dDB3jG3k3ZkAzsG4p3VHpMBM8nxvxQ2sxGeRXWI1Wm0=";
+    hash = "sha256-4h3q9J1+KufMaSuzbX9qaBwXPR8zhVpxQAXDBY3uPjM=";
   };
 
   nativeBuildInputs = [ makeWrapper jre ];
