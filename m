From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] move reference/eggBuildHook to reference/API listing
Date: Tue, 22 Aug 2023 15:44:20 +0000
Message-ID: <250780.patch.9229e4674bc2@nixpkgs.nixlore.dev>
In-Reply-To: <250780@nixpkgs.nixlore.dev>
References: <250780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250780/commits/9229e4674bc2c105e0cca5ac52aef17070fb96db
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 27b06df25a6f3..b6f82872f7208 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -287,8 +287,7 @@ are used in `buildPythonPackage`.
 
 #### pkgs.${python}.setupHooks.eggBuildHook {#python-pkgs-varPYTHON-setupHooks-eggBuildHook}
 
-`TODO`
-
+`eggBuildHook` to skip building for eggs.
 
 #### pkgs.${python}.setupHooks.eggInstallHook {#python-pkgs-varPYTHON-setupHooks-eggInstallHook}
 
@@ -806,7 +805,6 @@ Python 2 namespace packages may provide `__init__.py` that collide. In that case
 
 - `eggUnpackhook` to move an egg to the correct folder so it can be installed
   with the `eggInstallHook`
-- `eggBuildHook` to skip building for eggs.
 - `eggInstallHook` to install eggs.
 - `flitBuildHook` to build a wheel using `flit`.
 - `pipBuildHook` to build a wheel using `pip` and PEP 517. Note a build system
