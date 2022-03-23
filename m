From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/shells/nushell/default.nix
Date: Wed, 23 Mar 2022 17:19:40 +0000
Message-ID: <165473.patch.d2cd6e29575e@nixpkgs.nixlore.dev>
In-Reply-To: <165473@nixpkgs.nixlore.dev>
References: <165473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165473/commits/d2cd6e29575e079f6b970b448ca4825a7012d843
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
index 8a399e811c78..b77cad3d12b1 100644
--- a/pkgs/shells/nushell/default.nix
+++ b/pkgs/shells/nushell/default.nix
@@ -29,7 +29,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-gZ9r1Ryp5a7MjG9yM0pGCBYtM4GylZg7Sg9wCiB+SW0=";
 
-
   nativeBuildInputs = [ pkg-config ]
     ++ lib.optionals (withExtraFeatures && stdenv.isLinux) [ python3 ];
 
