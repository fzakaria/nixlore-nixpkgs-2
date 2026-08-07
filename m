From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] antfs-cli: fix version date
Date: Fri, 07 Aug 2026 01:27:10 +0000
Message-ID: <550063.patch.93d9f28e4962@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/93d9f28e4962e86e54080c67afc33ad67e1f9717
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Tigge/antfs-cli/commit/85a6cc6fe6fc0ec38399f5aa30fb39177c565b52 was made at 2017-01-18
---
 pkgs/by-name/an/antfs-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/antfs-cli/package.nix b/pkgs/by-name/an/antfs-cli/package.nix
index 1b3d5848295f..2ce61b624181 100644
--- a/pkgs/by-name/an/antfs-cli/package.nix
+++ b/pkgs/by-name/an/antfs-cli/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "antfs-cli";
-  version = "0-unstable-2017-02-11";
+  version = "0-unstable-2017-01-18";
   pyproject = true;
 
   meta = {
