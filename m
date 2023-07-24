From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/42] Create unified markdown files for contributing docs
Date: Mon, 24 Jul 2023 21:19:53 +0000
Message-ID: <245243.patch.d70091c3ad51@nixpkgs.nixlore.dev>
In-Reply-To: <245243@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243/commits/d70091c3ad51b3fa25cd495e0f5e286d1ee5bac9
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CONTRIBUTING-new.md   | 1 +
 doc/README.md         | 3 +--
 maintainers/README.md | 1 +
 nixos/README          | 5 -----
 nixos/README.md       | 5 +++++
 pkgs/README.md        | 1 +
 6 files changed, 9 insertions(+), 7 deletions(-)
 create mode 100644 CONTRIBUTING-new.md
 create mode 100644 maintainers/README.md
 delete mode 100644 nixos/README
 create mode 100644 nixos/README.md
 create mode 100644 pkgs/README.md

diff --git a/CONTRIBUTING-new.md b/CONTRIBUTING-new.md
new file mode 100644
index 000000000000..cbcab9ee1db7
--- /dev/null
+++ b/CONTRIBUTING-new.md
@@ -0,0 +1 @@
+# Contributing to Nixpkgs
diff --git a/doc/README.md b/doc/README.md
index 5395d7ca8f61..eea797403808 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -1,5 +1,4 @@
-
-# Nixpkgs/doc
+# Contributing to the Nixpkgs manual
 
 This directory houses the sources files for the Nixpkgs manual.
 
diff --git a/maintainers/README.md b/maintainers/README.md
new file mode 100644
index 000000000000..8438533da143
--- /dev/null
+++ b/maintainers/README.md
@@ -0,0 +1 @@
+# Nixpkgs Maintainers
diff --git a/nixos/README b/nixos/README
deleted file mode 100644
index ce4dd1988d2d..000000000000
--- a/nixos/README
+++ /dev/null
@@ -1,5 +0,0 @@
-*** NixOS ***
-
-NixOS is a Linux distribution based on the purely functional package
-management system Nix.  More information can be found at
-https://nixos.org/nixos and in the manual in doc/manual.
diff --git a/nixos/README.md b/nixos/README.md
new file mode 100644
index 000000000000..260209e94ee7
--- /dev/null
+++ b/nixos/README.md
@@ -0,0 +1,5 @@
+# NixOS
+
+NixOS is a Linux distribution based on the purely functional package
+management system Nix.  More information can be found at
+https://nixos.org/nixos and in the manual in doc/manual.
diff --git a/pkgs/README.md b/pkgs/README.md
new file mode 100644
index 000000000000..88180a953103
--- /dev/null
+++ b/pkgs/README.md
@@ -0,0 +1 @@
+# Contributing to Nixpkgs packages
