From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.sphinx-external-toc: Mark as broken
Date: Fri, 19 Aug 2022 07:40:24 +0000
Message-ID: <187402.patch.ca83e968f8f6@nixpkgs.nixlore.dev>
In-Reply-To: <187402@nixpkgs.nixlore.dev>
References: <187402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187402/commits/ca83e968f8f69f0596408d8d4850ffafc73edb0b
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/sphinx-external-toc/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx-external-toc/default.nix b/pkgs/development/python-modules/sphinx-external-toc/default.nix
index 009e4ef9c841..560b4d74b13b 100644
--- a/pkgs/development/python-modules/sphinx-external-toc/default.nix
+++ b/pkgs/development/python-modules/sphinx-external-toc/default.nix
@@ -37,5 +37,8 @@ buildPythonPackage rec {
     homepage = "https://github.com/executablebooks/sphinx-external-toc";
     license = licenses.mit;
     maintainers = with maintainers; [ marsam ];
+    # Missing Sphinx 5.X support
+    # https://github.com/executablebooks/sphinx-external-toc/issues/83
+    broken = true;
   };
 }
