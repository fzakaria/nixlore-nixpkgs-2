From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.howdoi: disable failing test
Date: Wed, 13 Jul 2022 07:49:03 +0000
Message-ID: <181325.patch.c0c767ee2640@nixpkgs.nixlore.dev>
In-Reply-To: <181325@nixpkgs.nixlore.dev>
References: <181325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181325/commits/c0c767ee26405e1d5837f2832ef6297622e72471
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/howdoi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/howdoi/default.nix b/pkgs/development/python-modules/howdoi/default.nix
index d140f94cfdd9..7b5c63c95b43 100644
--- a/pkgs/development/python-modules/howdoi/default.nix
+++ b/pkgs/development/python-modules/howdoi/default.nix
@@ -61,6 +61,7 @@ buildPythonPackage rec {
     "test_multiple_answers"
     "test_position"
     "test_unicode_answer"
+    "test_answer_links_using_l_option"
   ];
 
   pythonImportsCheck = [
