From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] lzip: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:25 +0000
Message-ID: <146601.patch.62b0a143e4e3@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/62b0a143e4e3bb235936e4f259263387de0b7327
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/by-name/lz/lzip/lzip-setup-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lz/lzip/lzip-setup-hook.sh b/pkgs/by-name/lz/lzip/lzip-setup-hook.sh
index 092ad7737dd1..c2df9a133503 100644
--- a/pkgs/by-name/lz/lzip/lzip-setup-hook.sh
+++ b/pkgs/by-name/lz/lzip/lzip-setup-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 lzipUnpackCmdHook() {
     [[ "$1" = *.tar.lz ]] && tar --lzip -xf "$1"
 }
