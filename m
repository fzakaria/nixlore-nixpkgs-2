From: "fanquake" <fanquake@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitcoin: 24.0.1 -> 24.1
Date: Fri, 26 May 2023 18:23:19 +0000
Message-ID: <234270.patch.48ea21013db8@nixpkgs.nixlore.dev>
In-Reply-To: <234270@nixpkgs.nixlore.dev>
References: <234270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234270/commits/48ea21013db8d686aa5f49c38ae8526ee64329ad
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2dfec9ca750d68af9a7237fe12d151d70b48055f)
---
 pkgs/applications/blockchains/bitcoin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
index 1c698927303c..f4e490325135 100644
--- a/pkgs/applications/blockchains/bitcoin/default.nix
+++ b/pkgs/applications/blockchains/bitcoin/default.nix
@@ -33,14 +33,14 @@ let
 in
 stdenv.mkDerivation rec {
   pname = if withGui then "bitcoin" else "bitcoind";
-  version = "24.0.1";
+  version = "24.1";
 
   src = fetchurl {
     urls = [
       "https://bitcoincore.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
     ];
     # hash retrieved from signed SHA256SUMS
-    sha256 = "12d4ad6dfab4767d460d73307e56d13c72997e114fad4f274650f95560f5f2ff";
+    sha256 = "8a0a3db3b2d9cc024e897113f70a3a65d8de831c129eb6d1e26ffa65e7bfaf4e";
   };
 
   nativeBuildInputs =
