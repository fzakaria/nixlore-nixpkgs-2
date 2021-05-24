From: "Sridhar Ratnakumar" <3998+srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update configuration-common.nix
Date: Mon, 24 May 2021 04:37:18 +0000
Message-ID: <124224.patch.e7116e4d4223@nixpkgs.nixlore.dev>
In-Reply-To: <124224@nixpkgs.nixlore.dev>
References: <124224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124224/commits/e7116e4d422315103a6cfea3c6bf2e4f41e88f6e
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 440544be9283..adc07ab851dc 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1949,7 +1949,7 @@ EOT
   # 2021-05-14: Testsuite is failing.
   # https://github.com/kcsongor/generic-lens/issues/133
   generic-optics = dontCheck super.generic-optics;
-  
+
   # ap-normalize tests are broken on macOS: https://github.com/srid/emanote/issues/15#issuecomment-846722081
   ap-normalize = dontCheck super.ap-normalize;
 
