From: "Ian Macalinao" <ian@moving.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] use z3 4.8 as default z3
Date: Sun, 28 Aug 2022 16:05:22 +0000
Message-ID: <188650.patch.b6e861e418a0@nixpkgs.nixlore.dev>
In-Reply-To: <188650@nixpkgs.nixlore.dev>
References: <188650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188650/commits/b6e861e418a022f963c23d25acc0085aef778645
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06b2d8311935..1ebe4ae5a4d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34637,7 +34637,7 @@ with pkgs;
     z3_4_11
     z3_4_8
     z3_4_7;
-  z3 = z3_4_11;
+  z3 = z3_4_8;
   z3_4_4_0 = callPackage ../applications/science/logic/z3/4.4.0.nix {
     python = python2;
     stdenv = if stdenv.isDarwin then stdenv else gcc49Stdenv;
