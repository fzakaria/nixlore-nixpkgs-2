From: "Andrey Vlasov" <andrassy_anderson@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] i2p: 1.8.0 -> 1.9.0
Date: Thu, 28 Jul 2022 18:54:17 +0000
Message-ID: <183442.patch.835ee238e489@nixpkgs.nixlore.dev>
In-Reply-To: <183442@nixpkgs.nixlore.dev>
References: <183442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183442/commits/835ee238e4896f7c41bcfefeff697817b1331267
X-GitHub-Login: Mr-Andersen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/i2p/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/i2p/default.nix b/pkgs/tools/networking/i2p/default.nix
index 7dd4464f4767..e835007fdc5b 100644
--- a/pkgs/tools/networking/i2p/default.nix
+++ b/pkgs/tools/networking/i2p/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "i2p";
-  version = "1.8.0";
+  version = "1.9.0";
 
   src = fetchurl {
     url = "https://files.i2p-projekt.de/${version}/i2psource_${version}.tar.bz2";
-    sha256 = "sha256-Ul8q0yZ/EwuBKWs90kEC/c8q3wmNVCctpOG+Sr2H3wQ=";
+    sha256 = "sha256-V/YYFQmMNVk9ft4wX5i5AVxMYTxyIxrQhOaAaj4qo3E=";
   };
 
   buildInputs = [ jdk ant gettext which ];
