From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonic-lineup: 1.0.1 -> 1.1, fix build
Date: Sun, 20 Sep 2020 13:55:33 +0000
Message-ID: <98323.patch.017b5c4f3023@nixpkgs.nixlore.dev>
In-Reply-To: <98323@nixpkgs.nixlore.dev>
References: <98323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98323/commits/017b5c4f3023a2513dfe5685949a32dab3751be6
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 60078b46628bd73e57f133b7dc290ae591551dcf)
---
 pkgs/applications/audio/sonic-lineup/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/sonic-lineup/default.nix b/pkgs/applications/audio/sonic-lineup/default.nix
index b837eb07cf1b..526dd245691b 100644
--- a/pkgs/applications/audio/sonic-lineup/default.nix
+++ b/pkgs/applications/audio/sonic-lineup/default.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "sonic-lineup";
-  version = "1.0.1";
+  version = "1.1";
 
   src = fetchurl {
-    url = "https://code.soundsoftware.ac.uk/attachments/download/2610/${pname}-${version}.tar.gz";
-    sha256 = "0w4v5zr81d8fh97y820r0vj1rrbl0kwgvhfkdnyl4hiabs97b1i7";
+    url = "https://code.soundsoftware.ac.uk/attachments/download/2765/${pname}-${version}.tar.gz";
+    sha256 = "0k45k9fawcm4s5yy05x00pgww7j8m7k2cxcc7g0fn9vqy7vcbq9h";
   };
 
   buildInputs =
