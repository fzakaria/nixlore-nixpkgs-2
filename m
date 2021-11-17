From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] etcd: drop services.etcd.package at tests
Date: Wed, 17 Nov 2021 01:06:36 +0000
Message-ID: <146331.patch.d6f128ca27b4@nixpkgs.nixlore.dev>
In-Reply-To: <146331@nixpkgs.nixlore.dev>
References: <146331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146331/commits/d6f128ca27b4fee3c84c9e80899dc2c7104149ff
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/etcd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/etcd.nix b/nixos/tests/etcd.nix
index 818ff3b0848d..79857778ae1b 100644
--- a/nixos/tests/etcd.nix
+++ b/nixos/tests/etcd.nix
@@ -10,7 +10,6 @@ import ./make-test-python.nix ({ pkgs, ... } : {
   nodes = {
     node = { ... }: {
       services.etcd.enable = true;
-      services.etcd.package = pkgs.etcd;
     };
   };
 
