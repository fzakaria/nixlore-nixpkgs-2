From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/prompt-toolkit/default.nix
Date: Thu, 28 Jul 2022 14:11:55 +0000
Message-ID: <183337.patch.230a5a42b910@nixpkgs.nixlore.dev>
In-Reply-To: <183337@nixpkgs.nixlore.dev>
References: <183337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183337/commits/230a5a42b910b5c01ffd069307d638c9815ea2be
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prompt-toolkit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prompt-toolkit/default.nix b/pkgs/development/python-modules/prompt-toolkit/default.nix
index 16857a9be7ca..f87558e5194c 100644
--- a/pkgs/development/python-modules/prompt-toolkit/default.nix
+++ b/pkgs/development/python-modules/prompt-toolkit/default.nix
@@ -29,9 +29,9 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  # tests/test_completion.py:206: AssertionError
-  # https://github.com/prompt-toolkit/python-prompt-toolkit/issues/1657
   disabledTests = [
+    # tests/test_completion.py:206: AssertionError
+    # https://github.com/prompt-toolkit/python-prompt-toolkit/issues/1657
     "test_pathcompleter_can_expanduser"
   ];
 
