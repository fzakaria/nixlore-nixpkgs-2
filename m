From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.rdkit: 2022.09.2 -> 2022.09.3
Date: Tue, 04 Apr 2023 06:30:56 +0000
Message-ID: <224600.patch.fbb6f8510d2f@nixpkgs.nixlore.dev>
In-Reply-To: <224600@nixpkgs.nixlore.dev>
References: <224600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224600/commits/fbb6f8510d2f739daa98c1c8956a367798c20a34
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rdkit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
index c9fefc06fc28..d31495d05ca2 100644
--- a/pkgs/development/python-modules/rdkit/default.nix
+++ b/pkgs/development/python-modules/rdkit/default.nix
@@ -40,7 +40,7 @@ let
 in
 buildPythonPackage rec {
   pname = "rdkit";
-  version = "2022.09.2";
+  version = "2022.09.3";
   format = "other";
 
   src =
@@ -51,7 +51,7 @@ buildPythonPackage rec {
       owner = pname;
       repo = pname;
       rev = "Release_${versionTag}";
-      hash = "sha256-9rnUWIQv4ctOgORLh9RZqZIz+Woml5S9rGlgGTTvlEA=";
+      hash = "sha256-I9OrhtNI5Uxr3BHyBdkeIw/emtfiyKtORF7Wq2WzLC4=";
     };
 
   unpackPhase = ''
