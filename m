From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] move reference/flitBuildHook to reference/API listing
Date: Tue, 22 Aug 2023 15:44:23 +0000
Message-ID: <250780.patch.970462cad369@nixpkgs.nixlore.dev>
In-Reply-To: <250780@nixpkgs.nixlore.dev>
References: <250780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250780/commits/970462cad369f703b0dccfdfbe9cb6408d371444
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 36e337a8c6a84..a4a1ee4608693 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -300,7 +300,7 @@ are used in `buildPythonPackage`.
 
 #### pkgs.${python}.setupHooks.flitBuildHook {#python-pkgs-varPYTHON-setupHooks-flitBuildHook}
 
-`TODO`
+`flitBuildHook` to build a wheel using `flit`.
 
 #### pkgs.${python}.setupHooks.pipBuildHook {#python-pkgs-varPYTHON-setupHooks-pipBuildHook}
 
@@ -804,7 +804,7 @@ Python 2 namespace packages may provide `__init__.py` that collide. In that case
 
 #### Setup hooks {#setup-hooks}
 
-- `flitBuildHook` to build a wheel using `flit`.
+
 - `pipBuildHook` to build a wheel using `pip` and PEP 517. Note a build system
   (e.g. `setuptools` or `flit`) should still be added as `nativeBuildInput`.
 - `pypaBuildHook` to build a wheel using
