From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] move reference/setuphooks intro to reference/API listing
Date: Tue, 22 Aug 2023 15:44:19 +0000
Message-ID: <250780.patch.93865add9709@nixpkgs.nixlore.dev>
In-Reply-To: <250780@nixpkgs.nixlore.dev>
References: <250780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250780/commits/93865add97094d8133251cdaf7183d0c63ffa87a
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index bbd579fd2bf0d..27b06df25a6f3 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -282,7 +282,8 @@ ps
 
 #### pkgs.${python}.setupHooks {#python-pkgs-varPYTHON-setupHooks}
 
-`TODO`
+The following are setup hooks specifically for Python packages. Most of these
+are used in `buildPythonPackage`.
 
 #### pkgs.${python}.setupHooks.eggBuildHook {#python-pkgs-varPYTHON-setupHooks-eggBuildHook}
 
@@ -803,9 +804,6 @@ Python 2 namespace packages may provide `__init__.py` that collide. In that case
 
 #### Setup hooks {#setup-hooks}
 
-The following are setup hooks specifically for Python packages. Most of these
-are used in `buildPythonPackage`.
-
 - `eggUnpackhook` to move an egg to the correct folder so it can be installed
   with the `eggInstallHook`
 - `eggBuildHook` to skip building for eggs.
