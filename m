From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volk: 2.5.0 -> 2.5.1
Date: Sun, 13 Feb 2022 14:06:43 +0000
Message-ID: <159851.patch.72c36f50eac1@nixpkgs.nixlore.dev>
In-Reply-To: <159851@nixpkgs.nixlore.dev>
References: <159851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159851/commits/72c36f50eac14197c2c783bc79d9f10f4376e559
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/volk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/volk/default.nix b/pkgs/development/libraries/volk/default.nix
index 40ae88bf71bb..73d4e00791c6 100644
--- a/pkgs/development/libraries/volk/default.nix
+++ b/pkgs/development/libraries/volk/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "volk";
-  version = "2.5.0";
+  version = "2.5.1";
 
   src = fetchFromGitHub {
     owner = "gnuradio";
     repo = pname;
     rev = "v${version}";
-    sha256 = "XvX6emv30bSB29EFm6aC+j8NGOxWqHCNv0Hxtdrq/jc=";
+    sha256 = "sha256-kbZE0zGFAunWDo35Ar9eGKnOtitAoOcr0p5EpPsxM3Y=";
     fetchSubmodules = true;
   };
 
