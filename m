From: "Samir Talwar" <samir@noodlesandwich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] geckodriver: Update the Cargo hash.
Date: Sun, 11 Apr 2021 16:03:44 +0000
Message-ID: <119164.patch.b3ac9fbc7626@nixpkgs.nixlore.dev>
In-Reply-To: <119164@nixpkgs.nixlore.dev>
References: <119164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119164/commits/b3ac9fbc76269f7cf5986e8b9501372b93d568b3
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/geckodriver/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/geckodriver/default.nix b/pkgs/development/tools/geckodriver/default.nix
index 78fd2243bec6..5d32375e56f1 100644
--- a/pkgs/development/tools/geckodriver/default.nix
+++ b/pkgs/development/tools/geckodriver/default.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage {
   });
 
   cargoPatches = [ ./cargo-lock.patch ];
-  cargoSha256 = "1fxm4jgg95igqadi97dzhrw7bhi5hfh7ww81c3z4yk0lznbzv6mx";
+  cargoSha256 = "1vajlcpyk77v6nvhs737yi8hs7ids9kz0sbwy29rm1vmmfjp2b27";
 
   buildInputs = [ libiconv ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
 
