From: "yourfavouriteuncle" <75366929+yourfavouriteuncle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/python-modules/python-lsp-black/default.nix
Date: Thu, 15 Jul 2021 23:48:12 +0000
Message-ID: <130327.patch.5bcc3d05ba6c@nixpkgs.nixlore.dev>
In-Reply-To: <130327@nixpkgs.nixlore.dev>
References: <130327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130327/commits/5bcc3d05ba6c9c0b686482dc9bfd8f35ba36d05c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/python-lsp-black/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-lsp-black/default.nix b/pkgs/development/python-modules/python-lsp-black/default.nix
index 399977731647..a8755d3dd53a 100644
--- a/pkgs/development/python-modules/python-lsp-black/default.nix
+++ b/pkgs/development/python-modules/python-lsp-black/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     sha256 = "1blxhj70jxb9xfbd4dxqikd262n6dn9dw5qhyml5yvdwxbv0bybc";
   };
 
-  disabled = !isPy3k;
+  disabled = pythonOlder "3.6";
 
   checkInputs = [ pytestCheckHook ];
 
