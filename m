From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jaeles: remove unnecessary `runVend`
Date: Wed, 05 Jan 2022 03:43:06 +0000
Message-ID: <153544.patch.4179e0fb4800@nixpkgs.nixlore.dev>
In-Reply-To: <153544@nixpkgs.nixlore.dev>
References: <153544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153544/commits/4179e0fb4800d7d15ade1fbcf8677470e1f11640
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/jaeles/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/security/jaeles/default.nix b/pkgs/tools/security/jaeles/default.nix
index e6e2905ed543..4580f08248d2 100644
--- a/pkgs/tools/security/jaeles/default.nix
+++ b/pkgs/tools/security/jaeles/default.nix
@@ -14,9 +14,7 @@ buildGoModule rec {
     hash = "sha256-IGB+TYMOOO7fvRfDe9y+JSXuDSMDVJK+N4hS+kezG48=";
   };
 
-  vendorSha256 = "sha256-3CKDkxvr7egHui6d8+25t9Zq2ePMUOULr+1NjEm4GXA=";
-
-  runVend = true;
+  vendorSha256 = "sha256-R2cP5zNuGUs0/KeaGhbQm1m5gVBVhpcFrS/jsph3EBk=";
 
   # Tests want to download signatures
   doCheck = false;
