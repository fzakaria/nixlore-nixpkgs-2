From: "ElXreno" <elxreno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashcat: 6.2.1 -> 6.2.2
Date: Mon, 14 Jun 2021 10:42:22 +0000
Message-ID: <126820.patch.96547db5e784@nixpkgs.nixlore.dev>
In-Reply-To: <126820@nixpkgs.nixlore.dev>
References: <126820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126820/commits/96547db5e784e38c5c22c411774383ac846b205b
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change-Id: I3aa4d98b448b1a046cdcc103011c58a1a67c23de
---
 pkgs/tools/security/hashcat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/hashcat/default.nix b/pkgs/tools/security/hashcat/default.nix
index f3e618354210..3f38493d752c 100644
--- a/pkgs/tools/security/hashcat/default.nix
+++ b/pkgs/tools/security/hashcat/default.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname   = "hashcat";
-  version = "6.2.1";
+  version = "6.2.2";
 
   src = fetchurl {
     url = "https://hashcat.net/files/hashcat-${version}.tar.gz";
-    sha256 = "sha256-SZTp7o7wUIgdXHmGsrlaOr8hFPeeTbqiilN/jirVyTs=";
+    sha256 = "0xbs3i5g2w8h5031jwgm13algs3f721k12fghnwfzi05fmzw8d0f";
   };
 
   nativeBuildInputs = [ makeWrapper ];
