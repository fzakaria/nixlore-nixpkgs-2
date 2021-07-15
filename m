From: "yourfavouriteuncle" <75366929+yourfavouriteuncle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/python-modules/python-lsp-black/default.nix
Date: Thu, 15 Jul 2021 23:48:11 +0000
Message-ID: <130327.patch.90a15c13372b@nixpkgs.nixlore.dev>
In-Reply-To: <130327@nixpkgs.nixlore.dev>
References: <130327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130327/commits/90a15c13372b4999403bb44945329db03ba60fe8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/python-lsp-black/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/python-lsp-black/default.nix b/pkgs/development/python-modules/python-lsp-black/default.nix
index 0cae8130c01c..399977731647 100644
--- a/pkgs/development/python-modules/python-lsp-black/default.nix
+++ b/pkgs/development/python-modules/python-lsp-black/default.nix
@@ -23,6 +23,8 @@ buildPythonPackage rec {
 
   checkInputs = [ pytestCheckHook ];
 
+  pythonImportsCheck = [ "pylsp_black" ];  
+
   propagatedBuildInputs = [ black toml python-lsp-server ];
 
   meta = with lib; {
