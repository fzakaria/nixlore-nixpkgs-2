From: "Sebastian Pipping" <sebastian@pipping.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/79] expat: 2.4.4 -> 2.4.5 (security)
Date: Mon, 28 Feb 2022 09:23:48 +0000
Message-ID: <162184.patch.f6340fa90627@nixpkgs.nixlore.dev>
In-Reply-To: <162184@nixpkgs.nixlore.dev>
References: <162184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162184/commits/f6340fa90627fd675cde40e27630089ab2737c48
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 62b1a57752816207137e3f7f8c1167c80eb08965)
---
 pkgs/development/libraries/expat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/expat/default.nix b/pkgs/development/libraries/expat/default.nix
index 322c6ecebbf6..77ad698dc7f0 100644
--- a/pkgs/development/libraries/expat/default.nix
+++ b/pkgs/development/libraries/expat/default.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "expat";
-  version = "2.4.4";
+  version = "2.4.5";
 
   src = fetchurl {
     url = "https://github.com/libexpat/libexpat/releases/download/R_${lib.replaceStrings ["."] ["_"] version}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-tdJdbjczUcLtGbVitHMtAdJYmsjI6eeWLY3xIHzDEbg=";
+    sha256 = "sha256-8q+Px83GOoeSDaOM1tEssRPDw6P0N0lbG2VB4M/zJXk=";
   };
 
   outputs = [ "out" "dev" ]; # TODO: fix referrers
