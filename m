From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "nixos/release: disable nfs3.simple"
Date: Fri, 24 Feb 2023 09:17:41 +0000
Message-ID: <217994.patch.40e320b28371@nixpkgs.nixlore.dev>
In-Reply-To: <217994@nixpkgs.nixlore.dev>
References: <217994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217994/commits/40e320b28371667ad9530e52097c448b33a6270f
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6a28e4887c87aca3d35cee92a68f0fcf82299439.
---
 nixos/release-small.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index ae9182dc2b90..05ff9ca2499f 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -39,8 +39,7 @@ in rec {
         login
         misc
         nat
-        # fails with kernel >= 5.15 https://github.com/NixOS/nixpkgs/pull/152505#issuecomment-1005049314
-        #nfs3
+        nfs3
         openssh
         php
         predictable-interface-names
