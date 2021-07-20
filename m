From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] diffsitter: remove comment
Date: Tue, 20 Jul 2021 18:11:04 +0000
Message-ID: <130835.patch.0c8ace38c233@nixpkgs.nixlore.dev>
In-Reply-To: <130835@nixpkgs.nixlore.dev>
References: <130835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130835/commits/0c8ace38c2336fea85b760f1383302ddd6d1d9f5
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/diffsitter/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/text/diffsitter/default.nix b/pkgs/tools/text/diffsitter/default.nix
index f649f8d838e4..a3df1d6a2278 100644
--- a/pkgs/tools/text/diffsitter/default.nix
+++ b/pkgs/tools/text/diffsitter/default.nix
@@ -47,7 +47,6 @@ rustPlatform.buildRustPackage rec {
   buildNoDefaultFeatures = true;
   buildFeatures = [
     "dynamic-grammar-libs"
-    # "better-build-info"
   ];
 
   nativeBuildInputs = [
