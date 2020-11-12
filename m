From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.block-io: allow ecdsa >= 0.15
Date: Thu, 12 Nov 2020 15:36:07 +0000
Message-ID: <103616.patch.0714b5f35977@nixpkgs.nixlore.dev>
In-Reply-To: <103616@nixpkgs.nixlore.dev>
References: <103616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103616/commits/0714b5f3597739651185af3b5f935ebd75b5ac58
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/block-io/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/block-io/default.nix b/pkgs/development/python-modules/block-io/default.nix
index 07d6cffe56c4..24ddd429cd93 100644
--- a/pkgs/development/python-modules/block-io/default.nix
+++ b/pkgs/development/python-modules/block-io/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
 
   preConfigure = ''
     substituteInPlace setup.py \
-      --replace "ecdsa==0.13" "ecdsa>=0.13" \
+      --replace "ecdsa==0.15" "ecdsa>=0.15" \
       --replace "base58==1.0.3" "base58>=1.0.3"
   '';
 
