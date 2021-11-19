From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] netbsd: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:27 +0000
Message-ID: <146601.patch.fa094a533705@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/fa094a533705349971aade93c95f02bfb472db65
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/os-specific/bsd/netbsd/pkgs/compat/compat-setup-hook.sh   | 1 +
 pkgs/os-specific/bsd/netbsd/pkgs/fts/fts-setup-hook.sh         | 1 +
 pkgs/os-specific/bsd/netbsd/pkgs/install/install-setup-hook.sh | 1 +
 3 files changed, 3 insertions(+)

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/compat/compat-setup-hook.sh b/pkgs/os-specific/bsd/netbsd/pkgs/compat/compat-setup-hook.sh
index acd90b7aa2f0..55405364ad9f 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/compat/compat-setup-hook.sh
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/compat/compat-setup-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # See pkgs/build-support/setup-hooks/role.bash
 getHostRole
 
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/fts/fts-setup-hook.sh b/pkgs/os-specific/bsd/netbsd/pkgs/fts/fts-setup-hook.sh
index b6cb5aaca05b..1458b214d421 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/fts/fts-setup-hook.sh
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/fts/fts-setup-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # See pkgs/build-support/setup-hooks/role.bash
 getHostRole
 
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/install/install-setup-hook.sh b/pkgs/os-specific/bsd/netbsd/pkgs/install/install-setup-hook.sh
index 4bfd4d785fac..397f942f8976 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/install/install-setup-hook.sh
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/install/install-setup-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 addNetBSDInstallMakeFlags() {
   export INSTALL_FILE="install -U -c"
   export INSTALL_DIR="install -U -d"
