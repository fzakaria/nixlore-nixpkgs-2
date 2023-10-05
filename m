From: "Krusl Lee" <peigong2013@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] delete comments
Date: Thu, 05 Oct 2023 12:25:33 +0000
Message-ID: <259176.patch.315eda68077f@nixpkgs.nixlore.dev>
In-Reply-To: <259176@nixpkgs.nixlore.dev>
References: <259176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259176/commits/315eda68077ffb6f496e100ba7a6f12141746b14
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxmlb/installed-tests-path.patch | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/libxmlb/installed-tests-path.patch b/pkgs/development/libraries/libxmlb/installed-tests-path.patch
index 94038feaee6c..d0691c7c1f4a 100644
--- a/pkgs/development/libraries/libxmlb/installed-tests-path.patch
+++ b/pkgs/development/libraries/libxmlb/installed-tests-path.patch
@@ -8,8 +8,6 @@ index 4a3ebde..0eb737d 100644
    libexecdir = join_paths(prefix, get_option('libexecdir'))
 -  installed_test_bindir = join_paths(libexecdir, 'installed-tests', meson.project_name())
 -  installed_test_datadir = join_paths(datadir, 'installed-tests', meson.project_name())
-+  #installed_test_bindir = join_paths(libexecdir, 'installed-tests', meson.project_name())
-+  #installed_test_datadir = join_paths(datadir, 'installed-tests', meson.project_name())
 +  installed_test_bindir = join_paths(get_option('installed_test_prefix'), 'libexec', 'installed-tests', meson.project_name())
 +  installed_test_datadir = join_paths(get_option('installed_test_prefix'), 'share', 'installed-tests', meson.project_name())
  endif
