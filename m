From: "Marek Mahut" <marek.mahut@fivebinaries.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] besu: 21.10.8 -> 22.4.3
Date: Wed, 06 Jul 2022 12:12:49 +0000
Message-ID: <180335.patch.cd7b4c19515f@nixpkgs.nixlore.dev>
In-Reply-To: <180335@nixpkgs.nixlore.dev>
References: <180335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180335/commits/cd7b4c19515fc7a757479c52222bd3f79800d087
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/besu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/besu/default.nix b/pkgs/applications/blockchains/besu/default.nix
index 550d65051e3e..d6ff8f365d69 100644
--- a/pkgs/applications/blockchains/besu/default.nix
+++ b/pkgs/applications/blockchains/besu/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "besu";
-  version = "21.10.8";
+  version = "22.4.3";
 
   src = fetchurl {
     url = "https://hyperledger.jfrog.io/artifactory/${pname}-binaries/${pname}/${version}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-0yXi42vDinB6nuv5IGj1AhYGqMa2Rku0tNWQCO+AFPw=";
+    sha256 = "sha256-8mPoLI2+mqI6woY/gq6mKhG3HT3rmkFUMuD6YE/0p3w=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
