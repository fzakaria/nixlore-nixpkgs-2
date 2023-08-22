From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] move reference/setuptoolsBuildHook to reference/API listing
Date: Tue, 22 Aug 2023 15:44:32 +0000
Message-ID: <250780.patch.a339a8050f19@nixpkgs.nixlore.dev>
In-Reply-To: <250780@nixpkgs.nixlore.dev>
References: <250780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250780/commits/a339a8050f19de8b51514cd8885eb53a5753615e
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 5b92dcbbe71de..751c25493e5b2 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -341,7 +341,7 @@ are used in `buildPythonPackage`.
 
 #### pkgs.${python}.setupHooks.setuptoolsBuildHook {#python-pkgs-varPYTHON-setupHooks-setuptoolsBuildHook}
 
-`TODO`
+`setuptoolsBuildHook` to build a wheel using `setuptools`.
 
 #### pkgs.${python}.setupHooks.setuptoolsCheckHook {#python-pkgs-varPYTHON-setupHooks-setuptoolsCheckHook}
 
@@ -813,7 +813,6 @@ Python 2 namespace packages may provide `__init__.py` that collide. In that case
 
 #### Setup hooks {#setup-hooks}
 
-- `setuptoolsBuildHook` to build a wheel using `setuptools`.
 - `setuptoolsCheckHook` to run tests with `python setup.py test`.
 - `sphinxHook` to build documentation and manpages using Sphinx.
 - `venvShellHook` to source a Python 3 `venv` at the `venvDir` location. A
