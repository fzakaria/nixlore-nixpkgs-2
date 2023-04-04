From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.rdkit: 2022.09.3 -> 2022.09.4
Date: Tue, 04 Apr 2023 06:30:57 +0000
Message-ID: <224600.patch.6da375d9270f@nixpkgs.nixlore.dev>
In-Reply-To: <224600@nixpkgs.nixlore.dev>
References: <224600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224600/commits/6da375d9270f9453e313d385eb27d0aa9e327286
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rdkit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
index d31495d05ca2..a1e152b45c6e 100644
--- a/pkgs/development/python-modules/rdkit/default.nix
+++ b/pkgs/development/python-modules/rdkit/default.nix
@@ -40,7 +40,7 @@ let
 in
 buildPythonPackage rec {
   pname = "rdkit";
-  version = "2022.09.3";
+  version = "2022.09.4";
   format = "other";
 
   src =
@@ -51,7 +51,7 @@ buildPythonPackage rec {
       owner = pname;
       repo = pname;
       rev = "Release_${versionTag}";
-      hash = "sha256-I9OrhtNI5Uxr3BHyBdkeIw/emtfiyKtORF7Wq2WzLC4=";
+      hash = "sha256-QnajbrhuEi8A0PB6YIP7TZFLjNKoAZonZSp1YfKaaTA=";
     };
 
   unpackPhase = ''
