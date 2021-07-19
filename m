From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/python-modules/pylsp-mypy/default.nix
Date: Mon, 19 Jul 2021 15:09:15 +0000
Message-ID: <130642.patch.a6ad95bd1be2@nixpkgs.nixlore.dev>
In-Reply-To: <130642@nixpkgs.nixlore.dev>
References: <130642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130642/commits/a6ad95bd1be29cfe4108d99429255bd745ae9fd9
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylsp-mypy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pylsp-mypy/default.nix b/pkgs/development/python-modules/pylsp-mypy/default.nix
index c800e1f6de91..a7d13bb32a2f 100644
--- a/pkgs/development/python-modules/pylsp-mypy/default.nix
+++ b/pkgs/development/python-modules/pylsp-mypy/default.nix
@@ -5,7 +5,7 @@
 , mypy
 , pytestCheckHook
 , python-lsp-server
-, pythonAtLeast
+, pythonOlder
 }:
 
 buildPythonPackage rec {
