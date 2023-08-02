From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] libfmvoice: 0.0.0-unstable-2023-05-21 -> 0.0.0-unstable-2023-12-05
Date: Wed, 02 Aug 2023 11:44:02 +0000
Message-ID: <246771.patch.31dfe8bca047@nixpkgs.nixlore.dev>
In-Reply-To: <246771@nixpkgs.nixlore.dev>
References: <246771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246771/commits/31dfe8bca0479e9df6ae72551a4bf7c7244f8886
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfmvoice/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libfmvoice/package.nix b/pkgs/by-name/li/libfmvoice/package.nix
index b2f71ac50bdf..06284bfd5eaf 100644
--- a/pkgs/by-name/li/libfmvoice/package.nix
+++ b/pkgs/by-name/li/libfmvoice/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfmvoice";
-  version = "0.0.0-unstable-2023-05-21";
+  version = "0.0.0-unstable-2023-12-05";
 
   src = fetchFromGitHub {
     owner = "vampirefrog";
     repo = "libfmvoice";
-    rev = "d4a2cd0ce0f934e511ef0bebbc060ba6e1b7f21f";
-    hash = "sha256-GbwnXmCe/ktl4l/lAdYLg5eu49+hUwbHa61P93CQGh4=";
+    rev = "38b1a0c627ef66fcd9c672c215d2b9849163df12";
+    hash = "sha256-kXthY9TynIXNX9wmgn13vs4Mrrv/dmEr7zlWiKstjGk=";
   };
 
   strictDeps = true;
