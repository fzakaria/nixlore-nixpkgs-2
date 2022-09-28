From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] millet: 0.3.9 -> 0.3.10
Date: Wed, 28 Sep 2022 21:03:01 +0000
Message-ID: <193396.patch.dac4a4cf5c21@nixpkgs.nixlore.dev>
In-Reply-To: <193396@nixpkgs.nixlore.dev>
References: <193396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193396/commits/dac4a4cf5c2168420f4b28802cf7251b7c2ab3a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/millet/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/millet/default.nix b/pkgs/development/tools/millet/default.nix
index ab22e97c5bcd..c4c6b25b43cb 100644
--- a/pkgs/development/tools/millet/default.nix
+++ b/pkgs/development/tools/millet/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "millet";
-  version = "0.3.9";
+  version = "0.3.10";
 
   src = fetchFromGitHub {
     owner = "azdavis";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-mG8vpcBcFACfVa8IFuax81pDeiloi0ustbAy6MOYpZs=";
+    sha256 = "sha256-7dTEir6U1FzI87XkxMXLX8HSVYiB95o25Bz993Eb8Jo=";
   };
 
-  cargoSha256 = "sha256-QoD5c2QZRKRO0gV+buvJN6d2RgfkA65AHibwJ4Kg/q8=";
+  cargoSha256 = "sha256-sHdAZBUk+PgF3i2dvKSbt5z0S/7W1nKbSIQXtPB5ino=";
 
   postPatch = ''
     rm .cargo/config.toml
