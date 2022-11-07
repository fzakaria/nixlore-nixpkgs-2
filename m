From: "David Calavera" <david.calavera@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-lambda: 0.11.2 -> 0.11.3
Date: Mon, 07 Nov 2022 03:09:51 +0000
Message-ID: <199963.patch.83255472687e@nixpkgs.nixlore.dev>
In-Reply-To: <199963@nixpkgs.nixlore.dev>
References: <199963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199963/commits/83255472687e2e4eb68c82c435b35a93cb8b39ac
X-GitHub-Login: calavera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Calavera <david.calavera@gmail.com>
---
 pkgs/development/tools/rust/cargo-lambda/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
index 068b7e36dfad..e4ae0ad4ca77 100644
--- a/pkgs/development/tools/rust/cargo-lambda/default.nix
+++ b/pkgs/development/tools/rust/cargo-lambda/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-lambda";
-  version = "0.11.2";
+  version = "0.11.3";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-IK4HVj8Y8Vz+mza8G9C+m5JRfNT3BWWdlbQQkJPu6RI=";
+    sha256 = "sha256-dEJOoV91DIQL7KPbLQrgCKdCF7ZMSZMHVLq6l1sg4F0=";
   };
 
-  cargoSha256 = "sha256-oSqoSvv8IiChtduQQA31wItHcsnRBAQgOCrQN4sjcx8=";
+  cargoSha256 = "sha256-qW4a4VPpPSdt0Z4nRA4/fHpW0cfDxOPQyEAdJidt+0o=";
 
   buildInputs = lib.optionals stdenv.isDarwin [ Security ];
 
@@ -32,6 +32,6 @@ rustPlatform.buildRustPackage rec {
     description = "A Cargo subcommand to help you work with AWS Lambda";
     homepage = "https://cargo-lambda.info";
     license = licenses.mit;
-    maintainers = with maintainers; [ taylor1791 ];
+    maintainers = with maintainers; [ taylor1791 calavera ];
   };
 }
