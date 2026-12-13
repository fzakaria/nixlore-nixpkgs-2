From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crossplane-cli: 2.5.0 -> 2.5.1
Date: Sun, 13 Dec 2026 11:51:00 +0000
Message-ID: <601812.patch.1eaf0cbbd9d9@nixpkgs.nixlore.dev>
In-Reply-To: <601812@nixpkgs.nixlore.dev>
References: <601812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601812/commits/1eaf0cbbd9d9e8162803ed8e0f629c0fef22f278
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crossplane-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crossplane-cli/package.nix b/pkgs/by-name/cr/crossplane-cli/package.nix
index 80e323a653ab..5fd6b45f3f15 100644
--- a/pkgs/by-name/cr/crossplane-cli/package.nix
+++ b/pkgs/by-name/cr/crossplane-cli/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "crossplane-cli";
-  version = "2.5.0";
+  version = "2.5.1";
 
   src = fetchFromGitHub {
     owner = "crossplane";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ksym0FzurF2fkpKtIiTJ184Wzj4Xz48uCUPSBUeSgbg=";
+    hash = "sha256-kdgFWGBiknkeMVyBdJyiGbgHN5YYe8hYM6C3HQTOOtc=";
   };
 
-  vendorHash = "sha256-FUzdO47z53XVQ3DLUKXe9TF2LogsSzobz13bzEmkH1U=";
+  vendorHash = "sha256-gtTfHKB5I457Szm6IdF+8PT6v89GPjpKEkUQbCDtiyM=";
 
   ldflags = [
     "-s"
