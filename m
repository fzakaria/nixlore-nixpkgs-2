From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipscan: 3.9.0 -> 3.9.1
Date: Sun, 12 Feb 2023 09:22:40 +0000
Message-ID: <215946.patch.2ed5845b93ee@nixpkgs.nixlore.dev>
In-Reply-To: <215946@nixpkgs.nixlore.dev>
References: <215946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215946/commits/2ed5845b93ee4fbc0a6d3e24142f49e6fba9b70d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ipscan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/ipscan/default.nix b/pkgs/tools/security/ipscan/default.nix
index 7611680c64af..9d3c1c657b6c 100644
--- a/pkgs/tools/security/ipscan/default.nix
+++ b/pkgs/tools/security/ipscan/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "ipscan";
-  version = "3.9.0";
+  version = "3.9.1";
 
   src = fetchurl {
     url = "https://github.com/angryip/ipscan/releases/download/${version}/ipscan_${version}_all.deb";
-    sha256 = "sha256-HpsEp5XSz118cbV2wT81hzQT4cgDEBnpUbpl45ZVvlg=";
+    sha256 = "sha256-qme2bZxBJLUuVymISTt4zaP/Q43CeYj/MDOMP20440s=";
   };
 
   sourceRoot = ".";
