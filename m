From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tixati: 2.89 -> 3.16
Date: Sat, 01 Oct 2022 02:08:29 +0000
Message-ID: <193815.patch.82f9c9aa8422@nixpkgs.nixlore.dev>
In-Reply-To: <193815@nixpkgs.nixlore.dev>
References: <193815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193815/commits/82f9c9aa84223365581c5506dd16e4a02b559c56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/tixati/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/p2p/tixati/default.nix b/pkgs/applications/networking/p2p/tixati/default.nix
index ed88546129fb..c19a072cf7f4 100644
--- a/pkgs/applications/networking/p2p/tixati/default.nix
+++ b/pkgs/applications/networking/p2p/tixati/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "tixati";
-  version = "2.89";
+  version = "3.16";
 
   src = fetchurl {
     url = "https://download2.tixati.com/download/tixati-${version}-1.x86_64.manualinstall.tar.gz";
-    sha256 = "sha256-fd7DMKoRxNmNjCxl2ViINjnCEXJrhJU4aaRT+NoB1vI=";
+    sha256 = "sha256-pKrLGiZEPRNoDHvetVKG+WBZA1zaIxowWK7Srg0u9JA=";
   };
 
   installPhase = ''
