From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] hylafaxplus: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:30 +0000
Message-ID: <146601.patch.38ee854b25a6@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/38ee854b25a6fc6bdcbf38475eec2754fe8bda2b
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/by-name/hy/hylafaxplus/post-install-check.sh | 1 +
 pkgs/by-name/hy/hylafaxplus/post-install.sh       | 1 +
 pkgs/by-name/hy/hylafaxplus/post-patch.sh         | 1 +
 3 files changed, 3 insertions(+)

diff --git a/pkgs/by-name/hy/hylafaxplus/post-install-check.sh b/pkgs/by-name/hy/hylafaxplus/post-install-check.sh
index 2850738edccc..792578c6eaf3 100644
--- a/pkgs/by-name/hy/hylafaxplus/post-install-check.sh
+++ b/pkgs/by-name/hy/hylafaxplus/post-install-check.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # check if the package contains all the files needed
 for x in faxq faxquit hfaxd faxcron faxqclean faxgetty
 do
diff --git a/pkgs/by-name/hy/hylafaxplus/post-install.sh b/pkgs/by-name/hy/hylafaxplus/post-install.sh
index ddc7c3f85eda..91b3e3625e58 100644
--- a/pkgs/by-name/hy/hylafaxplus/post-install.sh
+++ b/pkgs/by-name/hy/hylafaxplus/post-install.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Parts of the `install` make target don't
 # dare to set file modes (or owners), but put the
 # needed commands in a new file called `root.sh`.
diff --git a/pkgs/by-name/hy/hylafaxplus/post-patch.sh b/pkgs/by-name/hy/hylafaxplus/post-patch.sh
index 43ee91d2f62c..96d9e470d448 100644
--- a/pkgs/by-name/hy/hylafaxplus/post-patch.sh
+++ b/pkgs/by-name/hy/hylafaxplus/post-patch.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Replace strange default value for the nobody account.
 if test -n "@maxuid@"
 then
