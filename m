From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] move reference/pythonImportsCheckHook to reference/API listing
Date: Tue, 22 Aug 2023 15:44:29 +0000
Message-ID: <250780.patch.6da210234033@nixpkgs.nixlore.dev>
In-Reply-To: <250780@nixpkgs.nixlore.dev>
References: <250780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250780/commits/6da2102340334378cfef451816aca7d5b1bb2e32
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index ca0ec431864ee..400af88404ea3 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -328,7 +328,7 @@ are used in `buildPythonPackage`.
 
 #### pkgs.${python}.setupHooks.pythonImportsCheckHook {#python-pkgs-varPYTHON-setupHooks-pythonImportsCheckHook}
 
-`TODO`
+`pythonImportsCheckHook` to check whether importing the listed modules works.
 
 #### pkgs.${python}.setupHooks.pythonRelaxDepsHook {#python-pkgs-varPYTHON-setupHooks-pythonRelaxDepsHook}
 
@@ -812,7 +812,6 @@ Python 2 namespace packages may provide `__init__.py` that collide. In that case
 
 #### Setup hooks {#setup-hooks}
 
-- `pythonImportsCheckHook` to check whether importing the listed modules works.
 - `pythonRelaxDepsHook` will relax Python dependencies restrictions for the package.
   See [example usage](#using-pythonrelaxdepshook).
 - `pythonRemoveBinBytecode` to remove bytecode from the `/bin` folder.
