From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/25] debug QtCreatorAPIInternal.cmake patch
Date: Fri, 02 Sep 2022 20:01:38 +0000
Message-ID: <189504.patch.300ab8496f95@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504/commits/300ab8496f957286aeb99c17708d3146ab48bb4f
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/qtcreator/QtCreatorAPIInternal.cmake | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/qtcreator/QtCreatorAPIInternal.cmake b/pkgs/development/tools/qtcreator/QtCreatorAPIInternal.cmake
index ace1f3c8d1ce..7538bbaf3122 100644
--- a/pkgs/development/tools/qtcreator/QtCreatorAPIInternal.cmake
+++ b/pkgs/development/tools/qtcreator/QtCreatorAPIInternal.cmake
@@ -85,6 +85,10 @@ else ()
   set(_IDE_DATA_PATH "${CMAKE_INSTALL_DATAROOTDIR}/qtcreator")
   set(_IDE_DOC_PATH "${CMAKE_INSTALL_DATAROOTDIR}/doc/qtcreator")
   set(_IDE_BIN_PATH "${CMAKE_INSTALL_BINDIR}")
+  message("QtCreatorAPIInternal.cmake: CMAKE_INSTALL_BINDIR=${_IDE_BIN_PATH}")
+  message("QtCreatorAPIInternal.cmake: CMAKE_INSTALL_LIBDIR=${CMAKE_INSTALL_LIBDIR}")
+  message("QtCreatorAPIInternal.cmake: CMAKE_INSTALL_LIBEXECDIR=${CMAKE_INSTALL_LIBEXECDIR}")
+  message("QtCreatorAPIInternal.cmake: CMAKE_INSTALL_DATAROOTDIR=${CMAKE_INSTALL_DATAROOTDIR}")
   set(_IDE_LIBRARY_ARCHIVE_PATH "${_IDE_LIBRARY_PATH}")
 
   set(_IDE_HEADER_INSTALL_PATH "include/qtcreator")
