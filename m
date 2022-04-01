From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taplo-cli: 0.5.0 -> 0.6.0
Date: Fri, 01 Apr 2022 03:32:55 +0000
Message-ID: <166753.patch.0ee63eb86f26@nixpkgs.nixlore.dev>
In-Reply-To: <166753@nixpkgs.nixlore.dev>
References: <166753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166753/commits/0ee63eb86f26328992fe2479fff6864852f0afd3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/taplo-cli/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/taplo-cli/default.nix b/pkgs/development/tools/taplo-cli/default.nix
index e19de1c3cdf1..318eb8041773 100644
--- a/pkgs/development/tools/taplo-cli/default.nix
+++ b/pkgs/development/tools/taplo-cli/default.nix
@@ -2,14 +2,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "taplo-cli";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchCrate {
     inherit pname version;
-    sha256 = "sha256-+0smR1FDeJMSa/LaRM2M53updt5p8717DEaFItNXCdM=";
+    sha256 = "sha256-Vki2sjz69tTWGw0y/hivFJ1kyGqRY/lUaUBEliMNvlI=";
   };
 
-  cargoSha256 = "sha256-d7mysGYR72shXwvmDXr0oftSa+RtRoSbP++HBR40Mus=";
+  cargoSha256 = "sha256-XqQxWngLioxzhX8ZFAYP5CrL4oI30LxfdWyfAded0bo=";
 
   nativeBuildInputs = lib.optional stdenv.isLinux pkg-config;
 
