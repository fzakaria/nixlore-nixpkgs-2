From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olm: 3.2.1 -> 3.2.2
Date: Wed, 24 Feb 2021 13:14:05 +0000
Message-ID: <114242.patch.f4a724e629c6@nixpkgs.nixlore.dev>
In-Reply-To: <114242@nixpkgs.nixlore.dev>
References: <114242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114242/commits/f4a724e629c6762c3fee2e86a0cd66c0deca3b1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/olm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/olm/default.nix b/pkgs/development/libraries/olm/default.nix
index 4fbc34bcce63..59f4411ea32d 100644
--- a/pkgs/development/libraries/olm/default.nix
+++ b/pkgs/development/libraries/olm/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "olm";
-  version = "3.2.1";
+  version = "3.2.2";
 
   src = fetchurl {
     url = "https://matrix.org/git/olm/-/archive/${version}/${pname}-${version}.tar.gz";
-    sha256 = "0iacbi9iibhzifh1bk6bi5xin557lvqmbf4ccsb8drj50dbxjiyr";
+    sha256 = "sha256-/vZALryKULsRFuryxN4TrpElXRH/GnzuyoqXpAfjEPQ=";
   };
 
   nativeBuildInputs = [ cmake ];
