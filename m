From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openethereum: remove verifyCargoDeps
Date: Sat, 15 Aug 2020 00:38:15 +0000
Message-ID: <95467.patch.b84a2f47c695@nixpkgs.nixlore.dev>
In-Reply-To: <95467@nixpkgs.nixlore.dev>
References: <95467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95467/commits/b84a2f47c695c8657265641ccfa44ab8b55354ca
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/openethereum/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/blockchains/openethereum/default.nix b/pkgs/applications/blockchains/openethereum/default.nix
index 972a9fde1c00..7d5acc62050d 100644
--- a/pkgs/applications/blockchains/openethereum/default.nix
+++ b/pkgs/applications/blockchains/openethereum/default.nix
@@ -21,8 +21,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "1xliragihwjfc5qmfm0ng519bw8a28m1w1yqcl9mpk8zywiybaah";
 
-  verifyCargoDeps = true;
-
   cargoPatches = [ ./lock.patch ];
 
   LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
