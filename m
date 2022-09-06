From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.bitcoin-utils-fork-minimal: fix build
Date: Tue, 06 Sep 2022 21:36:44 +0000
Message-ID: <190063.patch.715011659f57@nixpkgs.nixlore.dev>
In-Reply-To: <190063@nixpkgs.nixlore.dev>
References: <190063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190063/commits/715011659f57ac8e18205c51b0c1ab317111b2e4
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bitcoin-utils-fork-minimal/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix b/pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix
index 820fa883676a..868641641fc9 100644
--- a/pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix
+++ b/pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     substituteInPlace setup.py \
       --replace "sympy==1.3" "sympy>=1.3" \
       --replace "base58==2.1.0" "base58>=2.1.0" \
-      --replace "ecdsa==0.13.3" "ecdsa>=0.13.3"
+      --replace "ecdsa==0.17.0" "ecdsa>=0.17.0"
   '';
 
   # Project doesn't ship tests
