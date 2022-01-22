From: "r2r-dev" <39031033+r2r-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] bazel_5: removed trailing spaces
Date: Sat, 22 Jan 2022 00:09:55 +0000
Message-ID: <156110.patch.a8de70bcc6c3@nixpkgs.nixlore.dev>
In-Reply-To: <156110@nixpkgs.nixlore.dev>
References: <156110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156110/commits/a8de70bcc6c3c48a1c5eef5af0e5ae2de4a3dc66
X-GitHub-Login: r2r-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: divanorama <divanorama@gmail.com>
---
 .../development/tools/build-managers/bazel/bazel_5/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
index 2b40acc5a746..97177f9ed030 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
@@ -419,7 +419,7 @@ stdenv.mkDerivation rec {
         substituteInPlace "$path" \
           --replace "/usr/bin/env python2" ${python27}/bin/python \
           --replace "/usr/bin/env python3" ${python3}/bin/python \
-          --replace /usr/bin/env ${coreutils}/bin/env 
+          --replace /usr/bin/env ${coreutils}/bin/env
       done
 
       # bazel test runner include references to /bin/bash
@@ -458,7 +458,6 @@ stdenv.mkDerivation rec {
       build --sandbox_debug
       EOF
 
-      
       cat >> tools/jdk/BUILD.tools <<EOF
       load("@bazel_tools//tools/jdk:default_java_toolchain.bzl", "default_java_toolchain", "NONPREBUILT_TOOLCHAIN_CONFIGURATION")
       default_java_toolchain(
