From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/bsuite/default.nix
Date: Sun, 17 Jul 2022 09:37:19 +0000
Message-ID: <181827.patch.af8834b5e08e@nixpkgs.nixlore.dev>
In-Reply-To: <181827@nixpkgs.nixlore.dev>
References: <181827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181827/commits/af8834b5e08e3d0999cb6be95d14fabbbcb3b4e2
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bsuite/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bsuite/default.nix b/pkgs/development/python-modules/bsuite/default.nix
index 08576e4e6244..955cd4951d7a 100644
--- a/pkgs/development/python-modules/bsuite/default.nix
+++ b/pkgs/development/python-modules/bsuite/default.nix
@@ -22,7 +22,8 @@
 , pytestCheckHook
 , dm-sonnet
 , rlax
-, distrax }:
+, distrax
+}:
 
 let bsuite = buildPythonPackage rec {
   pname = "bsuite";
