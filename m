From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python/hooks: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:35 +0000
Message-ID: <146601.patch.682214c2c297@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/682214c2c2975b4b34896eee548b0636b0727373
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/development/interpreters/python/hooks/conda-install-hook.sh | 1 +
 pkgs/development/interpreters/python/hooks/conda-unpack-hook.sh  | 1 +
 pkgs/development/interpreters/python/hooks/egg-build-hook.sh     | 1 +
 pkgs/development/interpreters/python/hooks/egg-install-hook.sh   | 1 +
 pkgs/development/interpreters/python/hooks/egg-unpack-hook.sh    | 1 +
 pkgs/development/interpreters/python/hooks/pip-build-hook.sh     | 1 +
 pkgs/development/interpreters/python/hooks/pip-install-hook.sh   | 1 +
 pkgs/development/interpreters/python/hooks/pytest-check-hook.sh  | 1 +
 .../interpreters/python/hooks/python-catch-conflicts-hook.sh     | 1 +
 .../interpreters/python/hooks/python-namespaces-hook.sh          | 1 +
 .../interpreters/python/hooks/python-recompile-bytecode-hook.sh  | 1 +
 .../interpreters/python/hooks/python-remove-bin-bytecode-hook.sh | 1 +
 .../interpreters/python/hooks/python-remove-tests-dir-hook.sh    | 1 +
 .../interpreters/python/hooks/setuptools-build-hook.sh           | 1 +
 pkgs/development/interpreters/python/hooks/venv-shell-hook.sh    | 1 +
 pkgs/development/interpreters/python/hooks/wheel-unpack-hook.sh  | 1 +
 16 files changed, 16 insertions(+)

diff --git a/pkgs/development/interpreters/python/hooks/conda-install-hook.sh b/pkgs/development/interpreters/python/hooks/conda-install-hook.sh
index 437ca46ff97c..d6363a961ccd 100644
--- a/pkgs/development/interpreters/python/hooks/conda-install-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/conda-install-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Setup hook to use in case a conda binary package is installed
 echo "Sourcing conda install hook"
 
diff --git a/pkgs/development/interpreters/python/hooks/conda-unpack-hook.sh b/pkgs/development/interpreters/python/hooks/conda-unpack-hook.sh
index b9d13fe1ee10..fb451315fc8e 100644
--- a/pkgs/development/interpreters/python/hooks/conda-unpack-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/conda-unpack-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Setup hook to use in case a conda binary package is fetched
 echo "Sourcing conda unpack hook"
 
diff --git a/pkgs/development/interpreters/python/hooks/egg-build-hook.sh b/pkgs/development/interpreters/python/hooks/egg-build-hook.sh
index d5abc8d55e5a..906c6bccdf1e 100644
--- a/pkgs/development/interpreters/python/hooks/egg-build-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/egg-build-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Setup hook to use for eggs
 echo "Sourcing egg-build-hook"
 
diff --git a/pkgs/development/interpreters/python/hooks/egg-install-hook.sh b/pkgs/development/interpreters/python/hooks/egg-install-hook.sh
index ae894fb1bde4..b93ee930f50e 100644
--- a/pkgs/development/interpreters/python/hooks/egg-install-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/egg-install-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Setup hook for eggs
 echo "Sourcing egg-install-hook"
 
diff --git a/pkgs/development/interpreters/python/hooks/egg-unpack-hook.sh b/pkgs/development/interpreters/python/hooks/egg-unpack-hook.sh
index 25d099bfc5ef..c2bda41b8ade 100644
--- a/pkgs/development/interpreters/python/hooks/egg-unpack-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/egg-unpack-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Setup hook to use in case an egg is fetched
 echo "Sourcing egg setup hook"
 
diff --git a/pkgs/development/interpreters/python/hooks/pip-build-hook.sh b/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
index 430951bac7c9..1c37a8916d07 100644
--- a/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Setup hook to use for pip projects
 # shellcheck shell=bash
 
diff --git a/pkgs/development/interpreters/python/hooks/pip-install-hook.sh b/pkgs/development/interpreters/python/hooks/pip-install-hook.sh
index 0f718a6c4bb8..37bf1b673673 100644
--- a/pkgs/development/interpreters/python/hooks/pip-install-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pip-install-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Setup hook for pip.
 # shellcheck shell=bash
 
diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
index 84643a3b50ca..98a1da24fb30 100644
--- a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Setup hook for pytest
 # shellcheck shell=bash
 
diff --git a/pkgs/development/interpreters/python/hooks/python-catch-conflicts-hook.sh b/pkgs/development/interpreters/python/hooks/python-catch-conflicts-hook.sh
index 6ba3d7f65cb4..d5665f58bdf7 100644
--- a/pkgs/development/interpreters/python/hooks/python-catch-conflicts-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-catch-conflicts-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Setup hook for detecting conflicts in Python packages
 echo "Sourcing python-catch-conflicts-hook.sh"
 
diff --git a/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh b/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh
index add56f5b6413..0c5f02180cee 100644
--- a/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Clean up __init__.py's found in namespace directories
 # shellcheck shell=bash
 
diff --git a/pkgs/development/interpreters/python/hooks/python-recompile-bytecode-hook.sh b/pkgs/development/interpreters/python/hooks/python-recompile-bytecode-hook.sh
index b64a44b650b3..eb3b96f59519 100644
--- a/pkgs/development/interpreters/python/hooks/python-recompile-bytecode-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-recompile-bytecode-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Setup hook for recompiling bytecode.
 # https://github.com/NixOS/nixpkgs/issues/81441
 echo "Sourcing python-recompile-bytecode-hook.sh"
diff --git a/pkgs/development/interpreters/python/hooks/python-remove-bin-bytecode-hook.sh b/pkgs/development/interpreters/python/hooks/python-remove-bin-bytecode-hook.sh
index 7e49251306e8..42d66ff1516e 100644
--- a/pkgs/development/interpreters/python/hooks/python-remove-bin-bytecode-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-remove-bin-bytecode-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Setup hook for removing bytecode from the bin folder
 echo "Sourcing python-remove-bin-bytecode-hook.sh"
 
diff --git a/pkgs/development/interpreters/python/hooks/python-remove-tests-dir-hook.sh b/pkgs/development/interpreters/python/hooks/python-remove-tests-dir-hook.sh
index 43c991b74469..77abe9a3e975 100644
--- a/pkgs/development/interpreters/python/hooks/python-remove-tests-dir-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-remove-tests-dir-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Clean up top-level tests directory in site-package installation.
 # shellcheck shell=bash
 
diff --git a/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
index 9f2185265b12..fdd79ed41bd8 100644
--- a/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Setup hook for setuptools.
 # shellcheck shell=bash
 
diff --git a/pkgs/development/interpreters/python/hooks/venv-shell-hook.sh b/pkgs/development/interpreters/python/hooks/venv-shell-hook.sh
index 958bfe98ee69..9ec88dbcb945 100644
--- a/pkgs/development/interpreters/python/hooks/venv-shell-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/venv-shell-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 venvShellHook() {
     echo "Executing venvHook"
     runHook preShellHook
diff --git a/pkgs/development/interpreters/python/hooks/wheel-unpack-hook.sh b/pkgs/development/interpreters/python/hooks/wheel-unpack-hook.sh
index d15ec0412c25..024e7f6490d4 100644
--- a/pkgs/development/interpreters/python/hooks/wheel-unpack-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/wheel-unpack-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Setup hook to use in case a wheel is fetched
 echo "Sourcing wheel setup hook"
 
