From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lumina.lumina: remove unneeded patch
Date: Mon, 27 Dec 2021 19:53:10 +0000
Message-ID: <152363.patch.6c41f9d7a57c@nixpkgs.nixlore.dev>
In-Reply-To: <152363@nixpkgs.nixlore.dev>
References: <152363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152363/commits/6c41f9d7a57caa6484b61fe25ae86536c27df377
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lumina/avoid-absolute-path-on-sessdir.patch       | 11 -----------
 1 file changed, 11 deletions(-)
 delete mode 100644 pkgs/desktops/lumina/lumina/avoid-absolute-path-on-sessdir.patch

diff --git a/pkgs/desktops/lumina/lumina/avoid-absolute-path-on-sessdir.patch b/pkgs/desktops/lumina/lumina/avoid-absolute-path-on-sessdir.patch
deleted file mode 100644
index f5ef6cba41f6..000000000000
--- a/pkgs/desktops/lumina/lumina/avoid-absolute-path-on-sessdir.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff -Naur lumina-1.0.0-Release-p1-OLD/src-qt5/OS-detect.pri lumina-1.0.0-Release-p1-PATCH/src-qt5/OS-detect.pri
---- lumina-1.0.0-Release-p1-OLD/src-qt5/OS-detect.pri	2016-08-09 12:04:30.000000000 -0300
-+++ lumina-1.0.0-Release-p1-PATCH/src-qt5/OS-detect.pri	2016-08-13 17:32:18.272137900 -0300
-@@ -55,7 +55,6 @@
-     #Use the defaults for everything else
- 
-   }else : linux-*{
--    L_SESSDIR=/usr/share/xsessions
-     OS=Linux
-     LIBS += -L/usr/local/lib -L/usr/lib -L/lib
- 
