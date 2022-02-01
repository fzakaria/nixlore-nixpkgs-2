From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] readline: add symlink to update-patch-set script
Date: Tue, 01 Feb 2022 12:17:41 +0000
Message-ID: <157688.patch.652deba33e1c@nixpkgs.nixlore.dev>
In-Reply-To: <157688@nixpkgs.nixlore.dev>
References: <157688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157688/commits/652deba33e1c9d68fe1802c1c06d274328ac351c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to make it easier to update the patch sets and put the file in the right place
---
 pkgs/development/libraries/readline/update-patch-set.sh | 1 +
 1 file changed, 1 insertion(+)
 create mode 120000 pkgs/development/libraries/readline/update-patch-set.sh

diff --git a/pkgs/development/libraries/readline/update-patch-set.sh b/pkgs/development/libraries/readline/update-patch-set.sh
new file mode 120000
index 000000000000..d4f5cd2f3126
--- /dev/null
+++ b/pkgs/development/libraries/readline/update-patch-set.sh
@@ -0,0 +1 @@
+../../../shells/bash/update-patch-set.sh
\ No newline at end of file
