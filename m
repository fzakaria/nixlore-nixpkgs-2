From: "derjohn" <himself@derjohn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kadena-chainweaver: Fixup! (for linter happiness)
Date: Sat, 15 Apr 2023 14:08:22 +0000
Message-ID: <226289.patch.c494f074f748@nixpkgs.nixlore.dev>
In-Reply-To: <226289@nixpkgs.nixlore.dev>
References: <226289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226289/commits/c494f074f74805838503824873ffa5b672956d0c
X-GitHub-Login: derjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/kadena-chainweaver/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/kadena-chainweaver/default.nix b/pkgs/applications/blockchains/kadena-chainweaver/default.nix
index 80fd7b19b300..ac60bb437f73 100644
--- a/pkgs/applications/blockchains/kadena-chainweaver/default.nix
+++ b/pkgs/applications/blockchains/kadena-chainweaver/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
       icon = "kadena-logo";
       desktopName = "Kadena Chainweaver ${version}";
       genericName = "Kadena Chainweaver Blockchain Wallet";
-      categories = [ "Finance"];
+      categories = [ "Finance" ];
     })
   ];
 
