From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/rars/default.nix
Date: Mon, 03 Jul 2023 16:07:02 +0000
Message-ID: <241306.patch.d66b90ae592a@nixpkgs.nixlore.dev>
In-Reply-To: <241306@nixpkgs.nixlore.dev>
References: <241306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241306/commits/d66b90ae592ae6b6e0e0482bef2885f12795d7ef
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
---
 pkgs/development/tools/rars/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rars/default.nix b/pkgs/development/tools/rars/default.nix
index ccec7ca1d441..8d51fc95cf4f 100644
--- a/pkgs/development/tools/rars/default.nix
+++ b/pkgs/development/tools/rars/default.nix
@@ -6,7 +6,7 @@ stdenvNoCC.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/TheThirdOne/rars/releases/download/v${version}/rars1_6.jar";
-    sha256 = "sha256-eA9zDrRXsbpgnpaKzMLIt32PksPZ2/MMx/2zz7FOjCQ=";
+    hash = "sha256-eA9zDrRXsbpgnpaKzMLIt32PksPZ2/MMx/2zz7FOjCQ=";
   };
 
   dontUnpack = true;
