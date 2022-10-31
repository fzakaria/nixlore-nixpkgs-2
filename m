From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] libksba: 1.6.0 -> 1.6.2
Date: Mon, 31 Oct 2022 18:00:31 +0000
Message-ID: <198814.patch.1a94c97706f2@nixpkgs.nixlore.dev>
In-Reply-To: <198814@nixpkgs.nixlore.dev>
References: <198814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198814/commits/1a94c97706f239e3b5ec258a9a1e2552a000929a
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Close #192215

Noteworthy changes in version 1.6.2 (2022-10-07) [C22/A14/R2]
------------------------------------------------
 * Fix integer overflow in the CRL parser.  [rK4b7d9cd4a0]
 Release-info: https://dev.gnupg.org/T6230

Noteworthy changes in version 1.6.1 (2022-09-16) [C22/A14/R1]
------------------------------------------------
 * Allow an OCSP server not to return the sent nonce.  [rK24992a4a7a]
 Release-info: https://dev.gnupg.org/T6210

(cherry picked from commit 8ec485f5142d9502e080e0318dba84e0a46f3f62)
---
 pkgs/development/libraries/libksba/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libksba/default.nix b/pkgs/development/libraries/libksba/default.nix
index e6fb5162b7a6..5bfb0d029cdf 100644
--- a/pkgs/development/libraries/libksba/default.nix
+++ b/pkgs/development/libraries/libksba/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libksba";
-  version = "1.6.0";
+  version = "1.6.2";
 
   src = fetchurl {
     url = "mirror://gnupg/libksba/libksba-${version}.tar.bz2";
-    sha256 = "sha256-2taD5vLZFdiAqkvtXOqaEVaQuJNbeKG74BZpGJMHpIs=";
+    sha256 = "fce01ccac59812bddadffacff017dac2e4762bdb6ebc6ffe06f6ed4f6192c971";
   };
 
   outputs = [ "out" "dev" "info" ];
