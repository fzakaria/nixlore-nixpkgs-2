From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gajim_1.7.3_=E2=86=92_1.8.0?=
Date: Thu, 01 Jun 2023 14:19:32 +0000
Message-ID: <235394.c1572148270@nixpkgs.nixlore.dev>
In-Reply-To: <235394@nixpkgs.nixlore.dev>
References: <235394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235394#issuecomment-1572148270
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

basic version bump was not successful

```diff
diff --git i/pkgs/applications/networking/instant-messengers/gajim/default.nix w/pkgs/applications/networking/instant-messengers/gajim/default.nix
index bc3269721b7..8d7d3b139ba 100644
--- i/pkgs/applications/networking/instant-messengers/gajim/default.nix
+++ w/pkgs/applications/networking/instant-messengers/gajim/default.nix
@@ -22,11 +22,11 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "gajim";
-  version = "1.7.3";
+  version = "1.8.0";
 
   src = fetchurl {
     url = "https://gajim.org/downloads/${lib.versions.majorMinor version}/gajim-${version}.tar.gz";
-    hash = "sha256-t8yzWfdsY8pXye7Dn5hME0bOHgf+MzuyVY3hweXc0xg=";
+    sha256 = "EgH8mt0am2l9z4csGHH6rpLqTzFiBRzOPB4NCEP8TUM=";
   };
 
   format = "pyproject";
```
