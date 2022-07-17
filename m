From: "gbtb" <goodbetterthebeast3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edgedb: 2022-06-27 -> 1.2.1
Date: Sun, 17 Jul 2022 12:31:49 +0000
Message-ID: <181838.patch.7bc6ff44b625@nixpkgs.nixlore.dev>
In-Reply-To: <181838@nixpkgs.nixlore.dev>
References: <181838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181838/commits/7bc6ff44b62507ec906b01f375d7d350d7d53483
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/edgedb/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/edgedb/default.nix b/pkgs/tools/networking/edgedb/default.nix
index 9fe04ee70daf..9dcc2201c8ca 100644
--- a/pkgs/tools/networking/edgedb/default.nix
+++ b/pkgs/tools/networking/edgedb/default.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "edgedb";
-  version = "unstable-2022-06-27";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "edgedb";
     repo = "edgedb-cli";
-    rev = "3c65c8bf0a09988356ad477d0ae234182f809b0a";
-    sha256 = "sha256-UqoRa5ZbPJEHo9wyyygrN1ssorgY3cLw/mMrCDXr4gw=";
+    rev = "v${version}";
+    sha256 = "sha256-vsPpWsOB3ewfT2gTX91OCh0bcSSuQ3wuSN7GZxARoF0=";
   };
 
-  cargoSha256 = "sha256-6HJkkem44+dat5bmVEM+7GSJFjCz1dYZeRIPEoEwNlI=";
+  cargoSha256 = "sha256-S6/TAo5Q4TLMhl29yHuJMmSokVJJhKryMeLJF4pjiG8=";
 
   nativeBuildInputs = [ makeWrapper pkg-config perl ];
 
