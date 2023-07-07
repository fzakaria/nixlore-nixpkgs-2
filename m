From: "Adrian Groh" <adrian.groh@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pfetch-rs: 2.7.0 -> 2.8.0
Date: Fri, 07 Jul 2023 15:08:57 +0000
Message-ID: <242081.patch.b20e23e94311@nixpkgs.nixlore.dev>
In-Reply-To: <242081@nixpkgs.nixlore.dev>
References: <242081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242081/commits/b20e23e94311d5e886dd529828e67ceb58c72468
X-GitHub-Login: Gobidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pfetch-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/pfetch-rs/default.nix b/pkgs/tools/misc/pfetch-rs/default.nix
index 4ceed388cd4b..6658657ad7f9 100644
--- a/pkgs/tools/misc/pfetch-rs/default.nix
+++ b/pkgs/tools/misc/pfetch-rs/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "pfetch-rs";
-  version = "2.7.0";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "Gobidev";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-KNd6EKYxuSNvWXNERZ+ZGq3HzRbE75LZPcAlfB4Aoyw=";
+    hash = "sha256-q8fjFm+xANWcchCUhZdabtmcw3ACpUgqFCYzDe/XY5E=";
   };
 
-  cargoHash = "sha256-Zxtf1OPsafm/BexDsHKb4Ei/ca3Nxz7c/U/A0AnAAI4=";
+  cargoHash = "sha256-PfOPQPjuLT4ESZHlnfZNOSeqlqskUCokA8AWGTEUkxk=";
 
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.AppKit
