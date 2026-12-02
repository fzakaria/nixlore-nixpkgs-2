From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] liquid-dsp: 1.8.3 -> 1.8.4
Date: Wed, 02 Dec 2026 15:43:16 +0000
Message-ID: <596677.patch.0eb976d29739@nixpkgs.nixlore.dev>
In-Reply-To: <596677@nixpkgs.nixlore.dev>
References: <596677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596677/commits/0eb976d29739d2c5436d640dae23b19acd56fa65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202154316.4XUuTiFsMUgpD1RQTDROoti5hkSBvV86Ppc7vjsrKQI@z>

---
 pkgs/by-name/li/liquid-dsp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liquid-dsp/package.nix b/pkgs/by-name/li/liquid-dsp/package.nix
index 4f266bf244d0..d8369750ab26 100644
--- a/pkgs/by-name/li/liquid-dsp/package.nix
+++ b/pkgs/by-name/li/liquid-dsp/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "liquid-dsp";
-  version = "1.8.3";
+  version = "1.8.4";
 
   src = fetchFromGitHub {
     owner = "jgaeddert";
     repo = "liquid-dsp";
     rev = "v${version}";
-    sha256 = "sha256-QRCPdngQCpC+o8fCLVoixPsZ25yI1ZEo8ePreC2S0Yk=";
+    sha256 = "sha256-1MofiIa2GoXRZNi4G7yZAXhQPCXm9iC1VJk7jXFj+jg=";
   };
 
   patches = [
