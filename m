From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] electron: don't track cache directory
Date: Tue, 03 Oct 2023 18:27:50 +0000
Message-ID: <258843.patch.f99464df35de@nixpkgs.nixlore.dev>
In-Reply-To: <258843@nixpkgs.nixlore.dev>
References: <258843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258843/commits/f99464df35de82fa6f4241bf3ef2fae7dce82982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/.gitignore | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/development/tools/electron/.gitignore

diff --git a/pkgs/development/tools/electron/.gitignore b/pkgs/development/tools/electron/.gitignore
new file mode 100644
index 000000000000..14d86ad62301
--- /dev/null
+++ b/pkgs/development/tools/electron/.gitignore
@@ -0,0 +1 @@
+/cache
