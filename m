From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] sdbus-cpp: reformat meta.longDescription
Date: Sun, 21 May 2023 01:33:26 +0000
Message-ID: <233127.patch.720f315c7536@nixpkgs.nixlore.dev>
In-Reply-To: <233127@nixpkgs.nixlore.dev>
References: <233127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233127/commits/720f315c7536b71c6102ba8074c1656f4d8f0913
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fit 80-char limit.
---
 pkgs/development/libraries/sdbus-cpp/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/sdbus-cpp/default.nix b/pkgs/development/libraries/sdbus-cpp/default.nix
index e354b3141a78..f4de15fcf203 100644
--- a/pkgs/development/libraries/sdbus-cpp/default.nix
+++ b/pkgs/development/libraries/sdbus-cpp/default.nix
@@ -37,14 +37,17 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/Kistler-Group/sdbus-cpp/blob/v${version}/ChangeLog";
     description = "High-level C++ D-Bus library designed to provide easy-to-use yet powerful API";
     longDescription = ''
-      sdbus-c++ is a high-level C++ D-Bus library for Linux designed to provide expressive, easy-to-use API in modern C++.
-      It adds another layer of abstraction on top of sd-bus, a nice, fresh C D-Bus implementation by systemd.
-      It's been written primarily as a replacement of dbus-c++, which currently suffers from a number of (unresolved) bugs,
-      concurrency issues and inherent design complexities and limitations.
+      sdbus-c++ is a high-level C++ D-Bus library for Linux designed to provide
+      expressive, easy-to-use API in modern C++.
+      It adds another layer of abstraction on top of sd-bus, a nice, fresh C
+      D-Bus implementation by systemd.
+      It's been written primarily as a replacement of dbus-c++, which currently
+      suffers from a number of (unresolved) bugs, concurrency issues and
+      inherent design complexities and limitations.
     '';
     mainProgram = "sdbus-c++-xml2cpp";
     license = licenses.lgpl2Only;
-    platforms = platforms.linux;
     maintainers = [ maintainers.ivar ];
+    platforms = platforms.linux;
   };
 }
