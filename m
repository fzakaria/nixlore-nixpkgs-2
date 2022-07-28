From: "Andrey Vlasov" <andrassy_anderson@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] i2p: 1.6.1 -> 1.8.0
Date: Thu, 28 Jul 2022 18:54:16 +0000
Message-ID: <183442.patch.13e426bbe649@nixpkgs.nixlore.dev>
In-Reply-To: <183442@nixpkgs.nixlore.dev>
References: <183442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183442/commits/13e426bbe649d9066235251cd1132a82dfe3c175
X-GitHub-Login: Mr-Andersen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/i2p/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/i2p/default.nix b/pkgs/tools/networking/i2p/default.nix
index 66a26ee98de1..7dd4464f4767 100644
--- a/pkgs/tools/networking/i2p/default.nix
+++ b/pkgs/tools/networking/i2p/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "i2p";
-  version = "1.6.1";
+  version = "1.8.0";
 
   src = fetchurl {
-    url = "https://download.i2p2.de/releases/${version}/i2psource_${version}.tar.bz2";
-    sha256 = "sha256-cZYGxMtRDeT+dPJLv6U5EacFMYIfwe55op49luqhZzM=";
+    url = "https://files.i2p-projekt.de/${version}/i2psource_${version}.tar.bz2";
+    sha256 = "sha256-Ul8q0yZ/EwuBKWs90kEC/c8q3wmNVCctpOG+Sr2H3wQ=";
   };
 
   buildInputs = [ jdk ant gettext which ];
