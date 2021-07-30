From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] algol68g: Trivial fix in patch
Date: Fri, 30 Jul 2021 17:36:09 +0000
Message-ID: <132093.patch.0ddbf92e95b7@nixpkgs.nixlore.dev>
In-Reply-To: <132093@nixpkgs.nixlore.dev>
References: <132093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132093/commits/0ddbf92e95b705633d8edc577e019febb130a4d8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/algol68g/0001-plotutils-png-support.diff          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/algol68g/0001-plotutils-png-support.diff b/pkgs/development/compilers/algol68g/0001-plotutils-png-support.diff
index beb3cb1c8bbe..14e7ccd56244 100644
--- a/pkgs/development/compilers/algol68g/0001-plotutils-png-support.diff
+++ b/pkgs/development/compilers/algol68g/0001-plotutils-png-support.diff
@@ -9,7 +9,7 @@ diff -Naur algol68g-2.8.4-old/source/plotutils.c algol68g-2.8.4-new/source/plotu
 -/*------------------------------------+
 -| Supported plotter type - pseudo GIF |
 -+------------------------------------*/
-+  } else if (!strcmp (device_type, "gif") || !strcmp (device_type, "gif")) {
++  } else if (!strcmp (device_type, "gif") || !strcmp (device_type, "png")) {
 +/*-------------------------------------------+
 +| Supported plotter type - pseudo GIF or PNG |
 ++-------------------------------------------*/
