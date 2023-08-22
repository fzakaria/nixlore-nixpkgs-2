From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] move reference/setuptoolsCheckHook to reference/API listing
Date: Tue, 22 Aug 2023 15:44:33 +0000
Message-ID: <250780.patch.2b790eed01fa@nixpkgs.nixlore.dev>
In-Reply-To: <250780@nixpkgs.nixlore.dev>
References: <250780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250780/commits/2b790eed01faf10943cd6fc15374fb9874f22f5f
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 751c25493e5b2..9e8fc0c1e8f59 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -345,7 +345,7 @@ are used in `buildPythonPackage`.
 
 #### pkgs.${python}.setupHooks.setuptoolsCheckHook {#python-pkgs-varPYTHON-setupHooks-setuptoolsCheckHook}
 
-`TODO`
+`setuptoolsCheckHook` to run tests with `python setup.py test`.
 
 #### pkgs.${python}.setupHooks.sphinxHook {#python-pkgs-varPYTHON-setupHooks-sphinxHook}
 
@@ -813,7 +813,6 @@ Python 2 namespace packages may provide `__init__.py` that collide. In that case
 
 #### Setup hooks {#setup-hooks}
 
-- `setuptoolsCheckHook` to run tests with `python setup.py test`.
 - `sphinxHook` to build documentation and manpages using Sphinx.
 - `venvShellHook` to source a Python 3 `venv` at the `venvDir` location. A
   `venv` is created if it does not yet exist. `postVenvCreation` can be used to
