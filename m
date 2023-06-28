From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lndconnect: refactor
Date: Wed, 28 Jun 2023 06:27:30 +0000
Message-ID: <240281.patch.3e048ea52ae9@nixpkgs.nixlore.dev>
In-Reply-To: <240281@nixpkgs.nixlore.dev>
References: <240281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240281/commits/3e048ea52ae9bfb76235e71780fe647a3ad46e15
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/lndconnect/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/blockchains/lndconnect/default.nix b/pkgs/applications/blockchains/lndconnect/default.nix
index 9a3aa137453b..860ca5a1bd6a 100644
--- a/pkgs/applications/blockchains/lndconnect/default.nix
+++ b/pkgs/applications/blockchains/lndconnect/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, lndconnect }:
+{ lib, buildGoModule, fetchFromGitHub }:
 buildGoModule rec {
   pname = "lndconnect";
   version = "0.2.1";
@@ -7,10 +7,10 @@ buildGoModule rec {
     owner = "LN-Zap";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-cuZkVeFUQq7+kQo/YjXCMPANUL5QooAWgegcoWo3M0c=";
+    hash = "sha256-cuZkVeFUQq7+kQo/YjXCMPANUL5QooAWgegcoWo3M0c=";
   };
 
-  vendorSha256 = "sha256-iE0nht3PH2R9pTyyrySk759untC7snGt3wTXk4/pjrU=";
+  vendorHash = "sha256-iE0nht3PH2R9pTyyrySk759untC7snGt3wTXk4/pjrU=";
 
   ldflags = [ "-s" "-w" ];
 
