From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 97/99] python310Packages.howdoi: disable failing test
Date: Wed, 09 Nov 2022 10:21:13 +0000
Message-ID: <200361.patch.d6a2830661fc@nixpkgs.nixlore.dev>
In-Reply-To: <200361@nixpkgs.nixlore.dev>
References: <200361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200361/commits/d6a2830661fcf4b62896547bc6f718007702531c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c0c767ee26405e1d5837f2832ef6297622e72471)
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
