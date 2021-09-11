From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/27] haskellPackages.hadolint: bump dep on language-docker to 10.1.2
Date: Sat, 11 Sep 2021 02:48:01 +0000
Message-ID: <137340.patch.e098455d8f63@nixpkgs.nixlore.dev>
In-Reply-To: <137340@nixpkgs.nixlore.dev>
References: <137340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137340/commits/e098455d8f634d68fabd304c1219d16862968e25
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2f39c42962ca..470f628ee3c1 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1931,7 +1931,7 @@ EOT
 
   # 2021-09-06: hadolint depends on language-docker >= 10.1
   hadolint = super.hadolint.override {
-    language-docker = self.language-docker_10_1_1;
+    language-docker = self.language-docker_10_1_2;
   };
 
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
