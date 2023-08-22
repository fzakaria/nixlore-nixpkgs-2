From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] move reference/wheelUnpackHook to reference/API listing
Date: Tue, 22 Aug 2023 15:44:37 +0000
Message-ID: <250780.patch.96531ee1d5f4@nixpkgs.nixlore.dev>
In-Reply-To: <250780@nixpkgs.nixlore.dev>
References: <250780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250780/commits/96531ee1d5f43107858c80f38e1226f5cd7b616b
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 1e53ecba0c48f..e6737434f2476 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -363,7 +363,8 @@ are used in `buildPythonPackage`.
 
 #### pkgs.${python}.setupHooks.wheelUnpackHook {#python-pkgs-varPYTHON-setupHooks-wheelUnpackHook}
 
-`TODO`
+`wheelUnpackHook` to move a wheel to the correct folder so it can be installed
+  with the `pipInstallHook`.
 
 #### pkgs.${python}.sitePackages {#python-pkgs-varPYTHON-sitePackages}
 
@@ -813,11 +814,6 @@ need them, you have to use `python.buildEnv`.
 Python 2 namespace packages may provide `__init__.py` that collide. In that case
 `python.buildEnv` should be used with `ignoreCollisions = true`.
 
-#### Setup hooks {#setup-hooks}
-
-- `wheelUnpackHook` to move a wheel to the correct folder so it can be installed
-  with the `pipInstallHook`.
-
 ### Development mode {#development-mode}
 
 Development or editable mode is supported. To develop Python packages
