From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] move reference/pythonCatchConflictsHook to reference/API listing
Date: Tue, 22 Aug 2023 15:44:28 +0000
Message-ID: <250780.patch.ba04431a0d4d@nixpkgs.nixlore.dev>
In-Reply-To: <250780@nixpkgs.nixlore.dev>
References: <250780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250780/commits/ba04431a0d4dabf5f81a75aa22751f40ea9ad234
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 22e510ee7e7b4..ca0ec431864ee 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -324,7 +324,7 @@ are used in `buildPythonPackage`.
 
 #### pkgs.${python}.setupHooks.pythonCatchConflictsHook {#python-pkgs-varPYTHON-setupHooks-pythonCatchConflictsHook}
 
-`TODO`
+`pythonCatchConflictsHook` to check whether a Python package is not already existing.
 
 #### pkgs.${python}.setupHooks.pythonImportsCheckHook {#python-pkgs-varPYTHON-setupHooks-pythonImportsCheckHook}
 
@@ -812,8 +812,6 @@ Python 2 namespace packages may provide `__init__.py` that collide. In that case
 
 #### Setup hooks {#setup-hooks}
 
-
-- `pythonCatchConflictsHook` to check whether a Python package is not already existing.
 - `pythonImportsCheckHook` to check whether importing the listed modules works.
 - `pythonRelaxDepsHook` will relax Python dependencies restrictions for the package.
   See [example usage](#using-pythonrelaxdepshook).
