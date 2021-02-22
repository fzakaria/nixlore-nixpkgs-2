From: "Jake Gillberg" <jake.gillberg@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] ..
Date: Mon, 22 Feb 2021 14:19:21 +0000
Message-ID: <114005.patch.1280b6f26841@nixpkgs.nixlore.dev>
In-Reply-To: <114005@nixpkgs.nixlore.dev>
References: <114005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114005/commits/1280b6f26841f83ca130985ee293fbb133ff5bdc
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index aa1b76043856..fbb86220dcde 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -695,7 +695,7 @@ self: super: {
         # compatibility with haskeline >= 0.8
         url = "https://github.com/idris-lang/Idris-dev/commit/89a87cf666eb8b27190c779e72d0d76eadc1bc14.patch";
         sha256 = "0fv493zlpgjsf57w0sncd4vqfkabfczp3xazjjmqw54m9rsfix35";
-      }),
+      })
       (pkgs.fetchpatch {
         # compatibility with megaparsec >= 9
         url = "https://github.com/idris-lang/Idris-dev/commit/6ea9bc913877d765048d7cdb7fc5aec60b196fac.patch";
