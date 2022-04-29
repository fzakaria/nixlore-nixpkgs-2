From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: update applications and openjdk-fork
Date: Fri, 29 Apr 2022 19:24:08 +0000
Message-ID: <170936.patch.054d4be3f526@nixpkgs.nixlore.dev>
In-Reply-To: <170936@nixpkgs.nixlore.dev>
References: <170936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170936/commits/054d4be3f52674e2968e317472184dcfbf0b9386
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/versions.json           | 42 +++++++++----------
 .../compilers/jetbrains-jdk/default.nix       |  4 +-
 2 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
index 7e48ace5161b..849448c4d5c7 100644
--- a/pkgs/applications/editors/jetbrains/versions.json
+++ b/pkgs/applications/editors/jetbrains/versions.json
@@ -11,10 +11,10 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
-      "version": "2022.1.1",
-      "sha256": "d4ffcb4371ee6e9f03704fa6282630349fd4ff4759846c02d43bb37e3caeae67",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.1.1.tar.gz",
-      "version-major-minor": "2022.1.1"
+      "version": "2022.1.2",
+      "sha256": "4b88640b09ce724d5b25cacba82a75eca9c57c6e1b0a01f77e78fdcd7af1a691",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.1.2.tar.gz",
+      "version-major-minor": "2022.1"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
@@ -75,9 +75,9 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2022.1",
-      "sha256": "e5d2018bf352f4ff17299d2ee4f286d654946fe4dac2ff47d3dc853820364673",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.1.tar.gz",
+      "version": "2022.1.1",
+      "sha256": "da19bab2157c9e4847c114192bc834c43d6c7417bd3b06532bda7120adb0bd5c",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.1.1.tar.gz",
       "version-major-minor": "2022.1"
     },
     "ruby-mine": {
@@ -109,10 +109,10 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
-      "version": "2022.1.1",
-      "sha256": "6ea0c0c972bad06fd0378a2c1e9a1cb1b3ec50d52cc98d0f9c98327cc7af2a1e",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.1.1.dmg",
-      "version-major-minor": "2022.1.1"
+      "version": "2022.1.2",
+      "sha256": "b3728a9226e3fd0f564cc21d3cd153de37043aa7a7162b6e50ec4c27caaede90",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.1.2.dmg",
+      "version-major-minor": "2022.1"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
@@ -173,9 +173,9 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2022.1",
-      "sha256": "38867fb7ca4b5af013f33b4db3b15994b6e732b121176f98480b5ff1b49ef17e",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.1.dmg",
+      "version": "2022.1.1",
+      "sha256": "9eb7ba29f887b6d45babdf9a9e8bac7edd936f866ff8263d5fcf77a457bd1960",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.1.1.dmg",
       "version-major-minor": "2022.1"
     },
     "ruby-mine": {
@@ -207,10 +207,10 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
-      "version": "2022.1.1",
-      "sha256": "2ba92ed34366b111a39ba0632d91dbaf232633f5f5557a208dd8ab7696179b6f",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.1.1-aarch64.dmg",
-      "version-major-minor": "2022.1.1"
+      "version": "2022.1.2",
+      "sha256": "585a81b311099859bc89a70591ff5638ad4d506d4b8c18d56e5088f7085b5937",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.1.2-aarch64.dmg",
+      "version-major-minor": "2022.1"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
@@ -271,9 +271,9 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2022.1",
-      "sha256": "273f40eda119a034ada821db2257e3b5c2bfb835c287365398237f5d9a9daad3",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.1-aarch64.dmg",
+      "version": "2022.1.1",
+      "sha256": "a12a1c0fa775a7105e21e6f4fe747a81f771d1629b9eb6786aad69491e812aff",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.1.1-aarch64.dmg",
       "version-major-minor": "2022.1"
     },
     "ruby-mine": {
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index bfff07aabcb2..89e9160fda2c 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -2,13 +2,13 @@
 
 openjdk11.overrideAttrs (oldAttrs: rec {
   pname = "jetbrains-jdk";
-  version = "11_0_13-b1751.25";
+  version = "11_0_14_1-b2043.45";
 
   src = fetchFromGitHub {
     owner = "JetBrains";
     repo = "JetBrainsRuntime";
     rev = "jb${version}";
-    sha256 = "sha256-TPNYZUkAoiZfp7Ci3fslKnRNGY1lnyIhXYUt6J31lwI=";
+    sha256 = "sha256-P75Jda3l4yFdtq6mffWwZQSEbjrJwMNfjohSZrPR87U=";
   };
   patches = [];
   meta = with lib; {
