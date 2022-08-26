From: "Veikka Valtteri Kallinen" <valtteri@kallinen.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.signal: 1.4.1 -> 1.4.2
Date: Fri, 26 Aug 2022 23:05:52 +0000
Message-ID: <188443.patch.609fb5b5ab4d@nixpkgs.nixlore.dev>
In-Reply-To: <188443@nixpkgs.nixlore.dev>
References: <188443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188443/commits/609fb5b5ab4d754fb88395474574daf5a8b6bf1f
X-GitHub-Login: rantlivelintkale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/signal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/signal/default.nix b/pkgs/development/octave-modules/signal/default.nix
index ae1339ca274a..b879b9f313a8 100644
--- a/pkgs/development/octave-modules/signal/default.nix
+++ b/pkgs/development/octave-modules/signal/default.nix
@@ -6,11 +6,11 @@
 
 buildOctavePackage rec {
   pname = "signal";
-  version = "1.4.1";
+  version = "1.4.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "1amfh7ifjqxz2kr34hgq2mq8ygmd5j3cjdk1k2dk6qcgic7n0y6r";
+    sha256 = "YqTgYRfcxDw2FpkF+CVdAVSBypgq6ukBOw2d8+SOcGI=";
   };
 
   requiredOctavePackages = [
