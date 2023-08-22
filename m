From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] move reference/pipInstallHook to reference/API listing
Date: Tue, 22 Aug 2023 15:44:25 +0000
Message-ID: <250780.patch.2339c88d4f6f@nixpkgs.nixlore.dev>
In-Reply-To: <250780@nixpkgs.nixlore.dev>
References: <250780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250780/commits/2339c88d4f6fe3f43bd6c74572e77ac860f5f60e
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index f8fb2e4721694..ad402d84021e0 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -309,7 +309,7 @@ are used in `buildPythonPackage`.
 
 #### pkgs.${python}.setupHooks.pipInstallHook {#python-pkgs-varPYTHON-setupHooks-pipInstallHook}
 
-`TODO`
+`pipInstallHook` to install wheels.
 
 #### pkgs.${python}.setupHooks.pytestCheckHook {#python-pkgs-varPYTHON-setupHooks-pytestCheckHook}
 
@@ -805,13 +805,10 @@ Python 2 namespace packages may provide `__init__.py` that collide. In that case
 
 #### Setup hooks {#setup-hooks}
 
-
-
 - `pypaBuildHook` to build a wheel using
   [`pypa/build`](https://pypa-build.readthedocs.io/en/latest/index.html) and
   PEP 517/518. Note a build system (e.g. `setuptools` or `flit`) should still
   be added as `nativeBuildInput`.
-- `pipInstallHook` to install wheels.
 - `pytestCheckHook` to run tests with `pytest`. See [example usage](#using-pytestcheckhook).
 - `pythonCatchConflictsHook` to check whether a Python package is not already existing.
 - `pythonImportsCheckHook` to check whether importing the listed modules works.
