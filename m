From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] generic: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:29 +0000
Message-ID: <146601.patch.a9befe4005aa@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/a9befe4005aa381ac7fbf519d494d3672d690f64
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/stdenv/generic/builder.sh         | 1 +
 pkgs/stdenv/generic/default-builder.sh | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
index fffe381e0656..1bd0b19652a9 100644
--- a/pkgs/stdenv/generic/builder.sh
+++ b/pkgs/stdenv/generic/builder.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 export PATH=
 for i in $initialPath; do
     if [ "$i" = / ]; then i=; fi
diff --git a/pkgs/stdenv/generic/default-builder.sh b/pkgs/stdenv/generic/default-builder.sh
index 8dc78c5fd168..387e28b53ff8 100644
--- a/pkgs/stdenv/generic/default-builder.sh
+++ b/pkgs/stdenv/generic/default-builder.sh
@@ -1 +1,2 @@
+# shellcheck shell=bash
 genericBuild
