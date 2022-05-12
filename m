From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/64] treewide: fix additional misspellings
Date: Thu, 12 May 2022 06:18:14 +0000
Message-ID: <172663.patch.241707de0a76@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/241707de0a7655bf24e215777b067e53a3de8524
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/guitarix/default.nix               | 2 +-
 pkgs/development/lisp-modules-new/doc/api.md               | 2 +-
 pkgs/development/lisp-modules-new/lisp-packages.nix        | 2 +-
 pkgs/development/lisp-modules-new/packages.nix             | 2 +-
 pkgs/servers/web-apps/cryptpad/node-packages-generated.nix | 2 +-
 pkgs/servers/web-apps/moodle/default.nix                   | 2 +-
 6 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/guitarix/default.nix b/pkgs/applications/audio/guitarix/default.nix
index 724280fbcdd5..f532fff53cc6 100644
--- a/pkgs/applications/audio/guitarix/default.nix
+++ b/pkgs/applications/audio/guitarix/default.nix
@@ -96,7 +96,7 @@ stdenv.mkDerivation rec {
     zita-resampler
   ];
 
-  # this doesnt build, probably because we have the wrong faust version:
+  # this doesn't build, probably because we have the wrong faust version:
   #       "--faust"
   # aproved versions are 2.20.2 and 2.15.11
   wafConfigureFlags = [
diff --git a/pkgs/development/lisp-modules-new/doc/api.md b/pkgs/development/lisp-modules-new/doc/api.md
index cc305b52f6e9..f5aed70de72a 100644
--- a/pkgs/development/lisp-modules-new/doc/api.md
+++ b/pkgs/development/lisp-modules-new/doc/api.md
@@ -76,7 +76,7 @@ Some libraries have multiple systems under one project, for example,
 to the Nix store. This prevents ASDF from referring to uncompiled
 systems on run time.
 
-Also useful when the `pname` is differrent than the system name, such
+Also useful when the `pname` is different than the system name, such
 as when using [reverse domain naming]. (see `jzon` ->
 `com.inuoe.jzon`)
 
diff --git a/pkgs/development/lisp-modules-new/lisp-packages.nix b/pkgs/development/lisp-modules-new/lisp-packages.nix
index 3e10f870759f..497d263baa97 100644
--- a/pkgs/development/lisp-modules-new/lisp-packages.nix
+++ b/pkgs/development/lisp-modules-new/lisp-packages.nix
@@ -107,7 +107,7 @@ let
       # installPhase. This prevents asdf from referring to uncompiled
       # systems on run time.
       #
-      # Also useful when the pname is differrent than the system name,
+      # Also useful when the pname is different than the system name,
       # such as when using reverse domain naming.
       systems ? [ pname ],
 
diff --git a/pkgs/development/lisp-modules-new/packages.nix b/pkgs/development/lisp-modules-new/packages.nix
index e858fa40288a..ba37fd6baaa4 100644
--- a/pkgs/development/lisp-modules-new/packages.nix
+++ b/pkgs/development/lisp-modules-new/packages.nix
@@ -16,7 +16,7 @@ let
   # Used by builds that would otherwise attempt to write into storeDir.
   #
   # Will run build two times, keeping all files created during the
-  # first run, exept the FASL's. Then using that directory tree as the
+  # first run, except the FASL's. Then using that directory tree as the
   # source of the second run.
   #
   # E.g. cl-unicode creating .txt files during compilation
diff --git a/pkgs/servers/web-apps/cryptpad/node-packages-generated.nix b/pkgs/servers/web-apps/cryptpad/node-packages-generated.nix
index 7321022c7ebf..06c5e854b55a 100644
--- a/pkgs/servers/web-apps/cryptpad/node-packages-generated.nix
+++ b/pkgs/servers/web-apps/cryptpad/node-packages-generated.nix
@@ -744,7 +744,7 @@ in
     ];
     buildInputs = globalBuildInputs;
     meta = {
-      description = "realtime collaborative visual editor with zero knowlege server";
+      description = "realtime collaborative visual editor with zero knowledge server";
       license = "AGPL-3.0+";
     };
     production = true;
diff --git a/pkgs/servers/web-apps/moodle/default.nix b/pkgs/servers/web-apps/moodle/default.nix
index 77f02e7a78cd..545969d6161b 100644
--- a/pkgs/servers/web-apps/moodle/default.nix
+++ b/pkgs/servers/web-apps/moodle/default.nix
@@ -42,7 +42,7 @@ in stdenv.mkDerivation rec {
           "admin/report"
         else
           throw "unknown moodle plugin type";
-        # we have to copy it, because the plugins have refrences to .. inside
+        # we have to copy it, because the plugins have references to .. inside
       in ''
         mkdir -p $out/share/moodle/${dir}/${p.name}
         cp -r ${p}/* $out/share/moodle/${dir}/${p.name}/
