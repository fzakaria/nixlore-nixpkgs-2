From: "Andrey Kuznetsov" <fear@loathing.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polkadot: 0.9.14 -> 0.9.15
Date: Tue, 11 Jan 2022 23:57:04 +0000
Message-ID: <154683.patch.9afcd8a52e7f@nixpkgs.nixlore.dev>
In-Reply-To: <154683@nixpkgs.nixlore.dev>
References: <154683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154683/commits/9afcd8a52e7fc1dcd5506471bdc97951a2f873ad
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/polkadot/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
index eddc2cd8a21e..332b117c0f49 100644
--- a/pkgs/applications/blockchains/polkadot/default.nix
+++ b/pkgs/applications/blockchains/polkadot/default.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "polkadot";
-  version = "0.9.14";
+  version = "0.9.15";
 
   src = fetchFromGitHub {
     owner = "paritytech";
     repo = "polkadot";
     rev = "v${version}";
-    sha256 = "sha256-SCi+hpdMUTX1NLF1RUce0d/2G19sVfJ5IsmM1xcAUKo=";
+    sha256 = "sha256-fyIT05B/BikxrnYv2mtledNDW77q4ZsKcWZFQbj81SE=";
   };
 
-  cargoSha256 = "sha256-ZcIsbMI96qX0LLJXmkCRS9g40ccZOH/upPbAA7XEZIw=";
+  cargoSha256 = "sha256-CBpulphwD/RxL8lOK3n3rgyyH6oMcV/KDsjSlNiGzxk=";
 
   nativeBuildInputs = [ clang ];
 
