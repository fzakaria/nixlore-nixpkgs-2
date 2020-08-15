From: "Aaron Janse" <aaron@ajanse.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/22] fix whitespace
Date: Sat, 15 Aug 2020 23:28:07 +0000
Message-ID: <95542.patch.29cdd8ae609d@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542/commits/29cdd8ae609d107889469610176aa53676382eb1
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/rust-sysroot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/test/rust-sysroot/default.nix b/pkgs/test/rust-sysroot/default.nix
index dd10807e3aae..cd07ef53c32d 100644
--- a/pkgs/test/rust-sysroot/default.nix
+++ b/pkgs/test/rust-sysroot/default.nix
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage rec {
     RUSTFLAGS = "-C link-arg=-nostartfiles";
 
     # Tests don't work for `no_std`. See https://os.phil-opp.com/testing/
-    doCheck = false; 
+    doCheck = false;
 
     meta = with lib; {
         description = "Test for using custom sysroots with buildRustPackage";
