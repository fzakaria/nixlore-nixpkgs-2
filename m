From: "Luke Rewega" <lrewega@buf.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go_1_18: 1.18 -> 1.18.1
Date: Wed, 13 Apr 2022 01:34:05 +0000
Message-ID: <168432.patch.130f2658d87c@nixpkgs.nixlore.dev>
In-Reply-To: <168432@nixpkgs.nixlore.dev>
References: <168432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168432/commits/130f2658d87c7d97d965ed9a4f84dd43fd438ff2
X-GitHub-Login: lrewega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.18.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.18.nix b/pkgs/development/compilers/go/1.18.nix
index a4cb013d94f2..94e5ac3eccf6 100644
--- a/pkgs/development/compilers/go/1.18.nix
+++ b/pkgs/development/compilers/go/1.18.nix
@@ -55,11 +55,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "go";
-  version = "1.18";
+  version = "1.18.1";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${version}.src.tar.gz";
-    sha256 = "sha256-OPQj20zINIg/K1I0QoL6ejn7uTZQ3GKhH98L5kCb2tY=";
+    sha256 = "sha256-79Q+DxQC4IO3OgPURLe2V2u0xTmsRiCLY6kWtprKQIg=";
   };
 
   # perl is used for testing go vet
