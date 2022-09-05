From: "Andrei Boar" <andrey.boar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] bob: exclude tui-example
Date: Mon, 05 Sep 2022 09:55:05 +0000
Message-ID: <189832.patch.8e90e4ae5048@nixpkgs.nixlore.dev>
In-Reply-To: <189832@nixpkgs.nixlore.dev>
References: <189832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189832/commits/8e90e4ae50483e54f2d95f6a61da7658b851210b
X-GitHub-Login: zuzuleinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bob/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bob/default.nix b/pkgs/development/tools/build-managers/bob/default.nix
index dd41859cc365..084bb4431f08 100644
--- a/pkgs/development/tools/build-managers/bob/default.nix
+++ b/pkgs/development/tools/build-managers/bob/default.nix
@@ -13,7 +13,7 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-R+zXGR5isoo76oc4lsFf9uCM0Kyi8dQiKEg4BUxtv+k=";
 
-  excludedPackages = ["example/server-db" "test/e2e"];
+  excludedPackages = ["example/server-db" "test/e2e" "tui-example"];
 
   # tests require network access
   doCheck = false;
