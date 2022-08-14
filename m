From: "Florian Amsallem" <florian.amsallem@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django_4: fix geos_gdal patch syntax error
Date: Sun, 14 Aug 2022 10:33:37 +0000
Message-ID: <186620.patch.6c83b76c250b@nixpkgs.nixlore.dev>
In-Reply-To: <186620@nixpkgs.nixlore.dev>
References: <186620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186620/commits/6c83b76c250b4e2ca9f0d1d7e126f6eb41644dab
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 43f65db139bed9f13d665fe24420feb8a0719745)
---
 .../python-modules/django/django_4_set_geos_gdal_lib.patch      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django/django_4_set_geos_gdal_lib.patch b/pkgs/development/python-modules/django/django_4_set_geos_gdal_lib.patch
index da73a93e8f22..b3da31f1e109 100644
--- a/pkgs/development/python-modules/django/django_4_set_geos_gdal_lib.patch
+++ b/pkgs/development/python-modules/django/django_4_set_geos_gdal_lib.patch
@@ -7,7 +7,7 @@ index 05b5732..91fafee 100644
      lib_path = settings.GDAL_LIBRARY_PATH
  except (AttributeError, ImportError, ImproperlyConfigured, OSError):
 -    lib_path = None
-+    lib_path = ""@gdal@/lib/libgdal@extension@"
++    lib_path = "@gdal@/lib/libgdal@extension@"
  
  if lib_path:
      lib_names = None
