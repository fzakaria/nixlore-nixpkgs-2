From: "Andrei Boar" <andrey.boar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] bob remove trailing whitespace
Date: Mon, 05 Sep 2022 09:55:01 +0000
Message-ID: <189832.patch.8fc7397deafb@nixpkgs.nixlore.dev>
In-Reply-To: <189832@nixpkgs.nixlore.dev>
References: <189832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189832/commits/8fc7397deafb1493e1948faffba27b9d88a87e9b
X-GitHub-Login: zuzuleinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bob/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bob/default.nix b/pkgs/development/tools/build-managers/bob/default.nix
index 9b957b97c046..40434df5401e 100644
--- a/pkgs/development/tools/build-managers/bob/default.nix
+++ b/pkgs/development/tools/build-managers/bob/default.nix
@@ -14,7 +14,7 @@ buildGoModule rec {
   vendorSha256 = "sha256-R+zXGR5isoo76oc4lsFf9uCM0Kyi8dQiKEg4BUxtv+k=";
 
   excludedPackages = ["example/server-db" "test/e2e"];
-  
+
   doCheck = false;
 
   meta = with lib; {
