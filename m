From: "Thomas Marchand" <thomas.marchand@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ledger-live-desktop: add th0rgal as maintainer
Date: Fri, 27 Nov 2020 10:21:01 +0000
Message-ID: <105130.patch.79c8fa4ac8c5@nixpkgs.nixlore.dev>
In-Reply-To: <105130@nixpkgs.nixlore.dev>
References: <105130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105130/commits/79c8fa4ac8c5e1b66f5153bc29b9cc22b9cea854
X-GitHub-Login: Th0rgal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/ledger-live-desktop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/ledger-live-desktop/default.nix b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
index a2f0a3f9143b..2e6e2e592b12 100644
--- a/pkgs/applications/blockchains/ledger-live-desktop/default.nix
+++ b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
@@ -30,7 +30,7 @@ in appimageTools.wrapType2 rec {
     description = "Wallet app for Ledger Nano S and Ledger Blue";
     homepage = "https://www.ledger.com/live";
     license = licenses.mit;
-    maintainers = with maintainers; [ thedavidmeister nyanloutre RaghavSood ];
+    maintainers = with maintainers; [ thedavidmeister nyanloutre RaghavSood th0rgal ];
     platforms = [ "x86_64-linux" ];
   };
 }
