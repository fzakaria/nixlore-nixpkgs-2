From: "EvanPiro" <dev.evanpiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] update foundry
Date: Thu, 19 Jan 2023 14:09:23 +0000
Message-ID: <211587.patch.951501f0ebbe@nixpkgs.nixlore.dev>
In-Reply-To: <211587@nixpkgs.nixlore.dev>
References: <211587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211587/commits/951501f0ebbe1c37bf4a6eb0d12afdcb974237be
X-GitHub-Login: EvanPiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/foundry/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/foundry/default.nix b/pkgs/development/tools/foundry/default.nix
index e68793e0d059..0b34f4c224f3 100644
--- a/pkgs/development/tools/foundry/default.nix
+++ b/pkgs/development/tools/foundry/default.nix
@@ -5,9 +5,9 @@ rustPlatform.buildRustPackage rec {
   version = "0.1.0";
 
   src = fetchFromGitHub {
-    owner = "EvanPiro";
+    owner = "foundry-rs";
     repo = pname;
-    rev = "a3eeca23a139fded8e0ffa87615a3570c1d96c16";
+    rev = "4c4480722be5e86ff6708cf341bff75988b410fc";
     hash = "sha256-XdT1KBl/VqUPg9Hl6XCP0aIHw7NZSfVbTNOisdfztx4=";
   };
 
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     description = "Foundry is a blazing fast, portable and modular toolkit for Ethereum application development written in Rust.";
-    homepage = "https://github.com/EvanPiro/foundry";
+    homepage = "https://github.com/foundry-rs/foundry";
     license = licenses.mit;
     maintainers = [ ];
   };
