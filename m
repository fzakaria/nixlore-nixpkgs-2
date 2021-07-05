From: "Delan Azabani" <delan@azabani.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] bore: meta.maintainers should be list of set, not set
Date: Mon, 05 Jul 2021 03:28:13 +0000
Message-ID: <129295.patch.befd9603212c@nixpkgs.nixlore.dev>
In-Reply-To: <129295@nixpkgs.nixlore.dev>
References: <129295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129295/commits/befd9603212cd2895b1b15734d368f57294771eb
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/bore/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/bore/default.nix b/pkgs/tools/networking/bore/default.nix
index 9885ca8be45a..a65473a8a9ac 100644
--- a/pkgs/tools/networking/bore/default.nix
+++ b/pkgs/tools/networking/bore/default.nix
@@ -1,5 +1,4 @@
 { lib, stdenv, rustPlatform, fetchFromBitbucket, llvmPackages, darwin, installShellFiles }:
-
 rustPlatform.buildRustPackage rec {
   pname = "bore";
   version = "0.3.3";
@@ -43,7 +42,7 @@ rustPlatform.buildRustPackage rec {
     description = "DNS query tool";
     homepage = "https://crates.io/crates/bore";
     license = licenses.isc;
-    maintainers = maintainers.delan;
+    maintainers = [ maintainers.delan ];
     mainProgram = "bore";
   };
 }
