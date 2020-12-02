From: "Justus K" <justus.k@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] format urxvt documentation
Date: Wed, 02 Dec 2020 19:31:57 +0000
Message-ID: <105725.patch.2baee430f8cd@nixpkgs.nixlore.dev>
In-Reply-To: <105725@nixpkgs.nixlore.dev>
References: <105725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105725/commits/2baee430f8cd5af2fc821ee1325e153882594121
X-GitHub-Login: Stupremee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/packages/urxvt.section.md | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/doc/builders/packages/urxvt.section.md b/doc/builders/packages/urxvt.section.md
index ee1b1c1c1107..1ee7b6e4504c 100644
--- a/doc/builders/packages/urxvt.section.md
+++ b/doc/builders/packages/urxvt.section.md
@@ -36,7 +36,7 @@ map (p: p.name) pkgs.rxvt-unicode.plugins
 
 Alternatively, if your shell is bash or zsh and have completion enabled, simply type `nixpkgs.rxvt-unicode.plugins.<tab>`.
 
-In addition to `plugins` the options `extraDeps` and `perlDeps` can be used to install extra packages.  `extraDeps` can be used, for example, to provide `xsel` (a clipboard manager) to the clipboard plugin, without installing it globally:
+In addition to `plugins` the options `extraDeps` and `perlDeps` can be used to install extra packages. `extraDeps` can be used, for example, to provide `xsel` (a clipboard manager) to the clipboard plugin, without installing it globally:
 
 ```nix
 rxvt-unicode.override {
@@ -46,7 +46,7 @@ rxvt-unicode.override {
 }
 ```
 
-`perlDeps` is a handy way to provide Perl packages to your custom plugins (in `$HOME/.urxvt/ext`). For example, if you need `AnyEvent` you can do: 
+`perlDeps` is a handy way to provide Perl packages to your custom plugins (in `$HOME/.urxvt/ext`). For example, if you need `AnyEvent` you can do:
 
 ```nix
 rxvt-unicode.override {
@@ -58,10 +58,9 @@ rxvt-unicode.override {
 
 ## Packaging urxvt plugins {#sec-urxvt-pkg}
 
-Urxvt plugins resides in `pkgs/applications/misc/rxvt-unicode-plugins`.  To add a new plugin create an expression in a subdirectory and add the package to the set in `pkgs/applications/misc/rxvt-unicode-plugins/default.nix`.
-
-A plugin can be any kind of derivation, the only requirement is that it should always install perl scripts in `$out/lib/urxvt/perl`.  Look for existing plugins for examples.
+Urxvt plugins resides in `pkgs/applications/misc/rxvt-unicode-plugins`. To add a new plugin create an expression in a subdirectory and add the package to the set in `pkgs/applications/misc/rxvt-unicode-plugins/default.nix`.
 
+A plugin can be any kind of derivation, the only requirement is that it should always install perl scripts in `$out/lib/urxvt/perl`. Look for existing plugins for examples.
 
 If the plugin is itself a perl package that needs to be imported from other plugins or scripts, add the following passthrough:
 
