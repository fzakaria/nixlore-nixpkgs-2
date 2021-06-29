From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/33] sigal: remove optional dependency boto
Date: Tue, 29 Jun 2021 14:50:10 +0000
Message-ID: <128634.patch.11bc62d8d4b7@nixpkgs.nixlore.dev>
In-Reply-To: <128634@nixpkgs.nixlore.dev>
References: <128634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128634/commits/11bc62d8d4b74032d2c0159d7cf6d2f124a3a4c3
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not support Python 3.9.
---
 pkgs/applications/misc/sigal/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/sigal/default.nix b/pkgs/applications/misc/sigal/default.nix
index 860e8f8adb59..20b944efd5d5 100644
--- a/pkgs/applications/misc/sigal/default.nix
+++ b/pkgs/applications/misc/sigal/default.nix
@@ -21,7 +21,6 @@ python3Packages.buildPythonApplication rec {
     blinker
     natsort
     # extras_require
-    boto
     brotli
     feedgenerator
     zopfli
