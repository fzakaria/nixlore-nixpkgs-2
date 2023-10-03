From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vegeta: update rev
Date: Tue, 03 Oct 2023 04:12:35 +0000
Message-ID: <258715.patch.9bb85cc5c840@nixpkgs.nixlore.dev>
In-Reply-To: <258715@nixpkgs.nixlore.dev>
References: <258715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258715/commits/9bb85cc5c8406525b258bf5bab900cb0c1ad2571
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/tools/networking/vegeta/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/vegeta/default.nix b/pkgs/tools/networking/vegeta/default.nix
index 05fab861f3d7..caa420cbfa7a 100644
--- a/pkgs/tools/networking/vegeta/default.nix
+++ b/pkgs/tools/networking/vegeta/default.nix
@@ -6,7 +6,7 @@
 buildGoModule rec {
   pname = "vegeta";
   version = "12.11.1";
-  rev = "e04d9c0df8177e8633bff4afe7b39c2f3a9e7dea";
+  rev = "6fbe391628eeeae1adf39522a55078797e6e7f2e";
 
   src = fetchFromGitHub {
     owner = "tsenart";
