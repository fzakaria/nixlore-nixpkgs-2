From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] bash: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:12 +0000
Message-ID: <146601.patch.5a628b5a8322@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/5a628b5a83221a09cb48c45b280d551afb074a73
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/shells/bash/update-patch-set.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/shells/bash/update-patch-set.sh b/pkgs/shells/bash/update-patch-set.sh
index 0467a2aae4d6..2ced0c86b0db 100755
--- a/pkgs/shells/bash/update-patch-set.sh
+++ b/pkgs/shells/bash/update-patch-set.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell --pure -i bash -p wget -p gnupg -p cacert -p nix
+# shellcheck shell=bash
 
 # Update patch set for GNU Bash or Readline.
 
