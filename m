From: "Matthew Mazzanti" <matthewmazzanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix typo
Date: Sat, 20 Mar 2021 19:04:54 +0000
Message-ID: <117053.patch.97d662c46ecb@nixpkgs.nixlore.dev>
In-Reply-To: <117053@nixpkgs.nixlore.dev>
References: <117053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117053/commits/97d662c46ecbe9d9832c76e685dc46fa3732409d
X-GitHub-Login: matthewmazzanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/openssh/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index ab6769c20565..53033b57442f 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -9,7 +9,7 @@
 
 { lib, stdenv
 # This *is* correct, though unusual. as a way of getting krb5-config from the
-# pacakge without splicing See: https://github.com/NixOS/nixpkgs/pull/107606
+# package without splicing See: https://github.com/NixOS/nixpkgs/pull/107606
 , pkgs
 , fetchurl
 , fetchpatch
