From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gmime/3.x: add missing iconv-detect.h
Date: Thu, 06 Apr 2023 02:43:06 +0000
Message-ID: <224933.patch.2967ce8612f6@nixpkgs.nixlore.dev>
In-Reply-To: <224933@nixpkgs.nixlore.dev>
References: <224933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224933/commits/2967ce8612f6cd5cd94f0e10e0d5ca6c72c9fcad
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gmime/iconv-detect.h | 6 ++++++
 1 file changed, 6 insertions(+)
 create mode 100644 pkgs/development/libraries/gmime/iconv-detect.h

diff --git a/pkgs/development/libraries/gmime/iconv-detect.h b/pkgs/development/libraries/gmime/iconv-detect.h
new file mode 100644
index 000000000000..6d9dd05b59e2
--- /dev/null
+++ b/pkgs/development/libraries/gmime/iconv-detect.h
@@ -0,0 +1,6 @@
+/* This is an auto-generated header, DO NOT EDIT! */
+
+#define ICONV_ISO_INT_FORMAT "iso-%u-%u"
+#define ICONV_ISO_STR_FORMAT "iso-%u-%s"
+#define ICONV_SHIFT_JIS "shift-jis"
+#define ICONV_10646 "iso-10646"
